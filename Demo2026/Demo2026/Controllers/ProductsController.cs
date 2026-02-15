using Demo2026.Data;
using Demo2026.Models;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Rendering;
using Microsoft.EntityFrameworkCore;

namespace Demo2026.Controllers
{
    public class ProductsController : Controller
    {
        private readonly Context _context;

        public ProductsController(Context context)
        {
            _context = context;
        }

        public async Task<IActionResult> Index(string sortOrder, string searchString, string filter)
        {
            TempData.Keep("roleId");
            TempData.Keep("fullName");

            ViewBag.AmountSortParm = String.IsNullOrEmpty(sortOrder) ? "amount_desc" : "";
            var products = _context.Products.Include(p => p.Manufacturer).Include(p => p.Supplier).ToList();
            if (filter != null)
            {
                if (filter != "Все поставщики")
                    products = products.Where(p => p.Supplier.SupplierName == filter).ToList();
            }
            if (!String.IsNullOrEmpty(searchString))
            {
                products = products.Where(p => p.Name.Contains(searchString, StringComparison.OrdinalIgnoreCase)).ToList();
            }
            switch (sortOrder)
            {
                case "amount_desc":
                    products = products.OrderByDescending(s => s.Amount).ToList();
                    break;
                default:
                    products = products.OrderBy(s => s.Amount).ToList();
                    break;
            }

            var viewModel = products.Select(p => new ProductViewModel
            {
                Product = p 
            }).ToList();
            return View(viewModel);
        }

        public IActionResult Create()
        {
            TempData.Keep("roleId");
            TempData.Keep("fullName");
            ViewData["ManufacturerId"] = new SelectList(_context.Manufacturers, "ManufacturerId", "ManufacturerName");
            ViewData["SupplierId"] = new SelectList(_context.Suppliers, "SupplierId", "SupplierName");
            return View();
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Create([Bind("ProductId,Article,Name,Unit,Price,SupplierId,ManufacturerId,Category,CurrentDiscount,Amount,Description,Photo")] Product product)
        {
            TempData.Keep("roleId");
            TempData.Keep("fullName");
            if (ModelState.IsValid)
            {
                _context.Add(product);
                await _context.SaveChangesAsync();
                return RedirectToAction(nameof(Index));
            }
            ViewData["ManufacturerId"] = new SelectList(_context.Manufacturers, "ManufacturerId", "ManufacturerId", product.ManufacturerId);
            ViewData["SupplierId"] = new SelectList(_context.Suppliers, "SupplierId", "SupplierId", product.SupplierId);
            return View(product);
        }

        public async Task<IActionResult> Edit(int? id)
        {
            TempData.Keep("roleId");
            TempData.Keep("fullName");
            if (id == null)
            {
                return NotFound();
            }

            var product = await _context.Products.FindAsync(id);
            if (product == null)
            {
                return NotFound();
            }
            ViewData["ManufacturerId"] = new SelectList(_context.Manufacturers, "ManufacturerId", "ManufacturerName", product.ManufacturerId);
            ViewData["SupplierId"] = new SelectList(_context.Suppliers, "SupplierId", "SupplierName", product.SupplierId);

            return View(product);
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Edit(int id, [Bind("ProductId,Article,Name,Unit,Price,SupplierId,ManufacturerId,Category,CurrentDiscount,Amount,Description,Photo")] Product product)
        {
            TempData.Keep("roleId");
            TempData.Keep("fullName");
            if (id != product.ProductId)
            {
                return NotFound();
            }

            try
            {
                product.Photo = $"photo/{product.Photo}";
                _context.Update(product);
                await _context.SaveChangesAsync();
            }
            catch (DbUpdateConcurrencyException)
            {
                if (!ProductExists(product.ProductId))
                {
                    return NotFound();
                }
                else
                {
                    throw;
                }
            }
            return RedirectToAction(nameof(Index));
        }

        [HttpPost, ActionName("Delete")]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> DeleteConfirmed(int id)
        {
            try
            {
                TempData.Keep("roleId");
                TempData.Keep("fullName");
                var product = await _context.Products.FindAsync(id);
                if (product != null)
                {
                    _context.Products.Remove(product);
                }

                await _context.SaveChangesAsync();
                return RedirectToAction(nameof(Index));
            }
            catch (Exception ex)
            {
                var product = await _context.Products.FindAsync(id);
                ModelState.AddModelError("", "Невозможно удалить продукт, находящийся в заказе.");
                return View("Edit", product);
            }
        }

        private bool ProductExists(int id)
        {
            return _context.Products.Any(e => e.ProductId == id);
        }
    }
}
