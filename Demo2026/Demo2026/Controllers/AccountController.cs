using Demo2026.Data;
using Demo2026.Models;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace Demo2026.Controllers
{
    public class AccountController : Controller
    {
        private readonly Context _context;

        public AccountController(Context context)
        {
            _context = context;
        }

        [HttpPost]
        public async Task<IActionResult> Login(LoginViewModel model)
        {
            var user = await _context.Users.FirstOrDefaultAsync(emp => emp.Login == model.Login);
            if (user == null)
            {
                ModelState.AddModelError("", "Неверные учетные данные.");
                return View();
            }
            if (user.Password != model.Password)
            {
                ModelState.AddModelError("", "Неверные учетные данные.");
                return View();
            }

            if (user != null)
            {
                TempData["roleId"] = user.RoleId;
                @TempData["fullName"] = user.FullName;
                ViewBag.FullName = user.FullName;
                return Redirect("/Products/Index");
                
            }
            ModelState.AddModelError("", "Неверные учетные данные.");


            return View(model);
        }

        public async Task<IActionResult> GuestLogin(LoginViewModel model)
        {
            TempData["roleId"] = 0;
            @TempData["fullName"] = "Гость";
            return Redirect("/Products/Index");
        }

        [HttpGet]
        public IActionResult Login()
        {
            return View();
        }

        [HttpPost]
        public async Task<IActionResult> Logout()
        {
            TempData.Clear();
            return RedirectToAction("Login", "Account");
        }
    }
}
