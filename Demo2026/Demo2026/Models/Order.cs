using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;

namespace Demo2026.Models;

public partial class Order
{
    public int OrderId { get; set; }

    [Required(ErrorMessage = "Это поле обязательно для заполнения.")]
    public string OrderDate { get; set; } = null!;

    [Required(ErrorMessage = "Это поле обязательно для заполнения.")]
    public string DeliveryDate { get; set; } = null!;

    [Required(ErrorMessage = "Это поле обязательно для заполнения.")]
    public int PickUpPointId { get; set; }

    [Required(ErrorMessage = "Это поле обязательно для заполнения.")]
    public int UserId { get; set; }

    [Required(ErrorMessage = "Это поле обязательно для заполнения.")]
    public int Code { get; set; }

    [Required(ErrorMessage = "Это поле обязательно для заполнения.")]
    public string Status { get; set; } = null!;

    public virtual ICollection<OrderHasProduct> OrderHasProducts { get; set; } = new List<OrderHasProduct>();

    public virtual PickUpPoint PickUpPoint { get; set; } = null!;

    public virtual User User { get; set; } = null!;
}
