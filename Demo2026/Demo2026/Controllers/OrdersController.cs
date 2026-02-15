using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Rendering;
using Microsoft.EntityFrameworkCore;
using Demo2026.Data;
using Demo2026.Models;

namespace Demo2026.Controllers
{
    public class OrdersController : Controller
    {
        private readonly Context _context;

        public OrdersController(Context context)
        {
            _context = context;
        }

        public async Task<IActionResult> Index()
        {
            TempData.Keep("roleId");
            TempData.Keep("fullName");
            var context = _context.Orders.Include(o => o.PickUpPoint).Include(o => o.User);
            return View(await context.ToListAsync());
        }

        public IActionResult Create()
        {
            TempData.Keep("roleId");
            TempData.Keep("fullName");
            ViewData["PickUpPointId"] = new SelectList(_context.PickUpPoints, "PickUpPointId", "PickUpPointName");
            ViewData["UserId"] = new SelectList(_context.Users, "UserId", "FullName");
            return View();
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Create([Bind("OrderId,OrderDate,DeliveryDate,PickUpPointId,UserId,Code,Status")] Order order)
        {
            TempData.Keep("roleId");
            TempData.Keep("fullName");
            if (ModelState.IsValid)
            {
                _context.Add(order);
                await _context.SaveChangesAsync();
                return RedirectToAction(nameof(Index));
            }
            ViewData["PickUpPointId"] = new SelectList(_context.PickUpPoints, "PickUpPointId", "PickUpPointId", order.PickUpPointId);
            ViewData["UserId"] = new SelectList(_context.Users, "UserId", "UserId", order.UserId);
            return View(order);
        }

        public async Task<IActionResult> Edit(int? id)
        {
            TempData.Keep("roleId");
            TempData.Keep("fullName");

            if (id == null)
            {
                return NotFound();
            }

            var order = await _context.Orders.FindAsync(id);
            if (order == null)
            {
                return NotFound();
            }
            ViewData["PickUpPointId"] = new SelectList(_context.PickUpPoints, "PickUpPointId", "PickUpPointName", order.PickUpPointId);
            ViewData["UserId"] = new SelectList(_context.Users, "UserId", "FullName", order.UserId);
            return View(order);
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Edit(int id, [Bind("OrderId,OrderDate,DeliveryDate,PickUpPointId,UserId,Code,Status")] Order order)
        {
            TempData.Keep("roleId");
            TempData.Keep("fullName");

            if (id != order.OrderId)
            {
                return NotFound();
            }

            if (ModelState.IsValid)
            {
                try
                {
                    _context.Update(order);
                    await _context.SaveChangesAsync();
                }
                catch (DbUpdateConcurrencyException)
                {
                    if (!OrderExists(order.OrderId))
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
            ViewData["PickUpPointId"] = new SelectList(_context.PickUpPoints, "PickUpPointId", "PickUpPointId", order.PickUpPointId);
            ViewData["UserId"] = new SelectList(_context.Users, "UserId", "UserId", order.UserId);
            return View(order);
        }

        [HttpPost, ActionName("Delete")]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> DeleteConfirmed(int id)
        {
            try
            {
                TempData.Keep("roleId");
                TempData.Keep("fullName");
                var order = await _context.Orders.FindAsync(id);
                if (order != null)
                {
                    _context.Orders.Remove(order);
                }

                await _context.SaveChangesAsync();
                return RedirectToAction(nameof(Index));
            }
            catch (Exception ex)
            {
                var order = await _context.Orders.FindAsync(id);
                ModelState.AddModelError("", "Невозможно удалить данный элемент.");
                return View("Edit", order);
            }
        }

        private bool OrderExists(int id)
        {
            return _context.Orders.Any(e => e.OrderId == id);
        }
    }
}
