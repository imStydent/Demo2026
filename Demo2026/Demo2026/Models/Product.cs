using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;

namespace Demo2026.Models;

public partial class Product
{
    public int ProductId { get; set; }

    [Required(ErrorMessage = "Это поле обязательно для заполнения.")]
    public string Article { get; set; } = null!;

    [Required(ErrorMessage = "Это поле обязательно для заполнения.")]
    public string Name { get; set; } = null!;

    [Required(ErrorMessage = "Это поле обязательно для заполнения.")]
    public string Unit { get; set; } = null!;

    [Required(ErrorMessage = "Это поле обязательно для заполнения.")]
    [Range(0, double.MaxValue, ErrorMessage = "Число должно быть неотрицательным.")]
    public double Price { get; set; }

    [Required(ErrorMessage = "Это поле обязательно для заполнения.")]
    public int SupplierId { get; set; }

    [Required(ErrorMessage = "Это поле обязательно для заполнения.")]
    public int ManufacturerId { get; set; }

    [Required(ErrorMessage = "Это поле обязательно для заполнения.")]
    public string Category { get; set; } = null!;

    [Required(ErrorMessage = "Это поле обязательно для заполнения.")]
    [Range(0, double.MaxValue, ErrorMessage = "Число должно быть неотрицательным.")]
    public int CurrentDiscount { get; set; }

    [Required(ErrorMessage = "Это поле обязательно для заполнения.")]
    [Range(0, double.MaxValue, ErrorMessage = "Число должно быть неотрицательным.")]
    public int Amount { get; set; }

    public string? Description { get; set; }

    public string? Photo { get; set; }

    public virtual Manufacturer Manufacturer { get; set; } = null!;

    public virtual ICollection<OrderHasProduct> OrderHasProducts { get; set; } = new List<OrderHasProduct>();

    public virtual Supplier Supplier { get; set; } = null!;
}
