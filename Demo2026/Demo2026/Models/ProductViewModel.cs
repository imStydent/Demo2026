namespace Demo2026.Models
{
    public class ProductViewModel
    {
        public Product Product { get; set; }

        public double DiscountedPrice 
        { 
            get
            {
                return Product.Price - (Product.Price * Product.CurrentDiscount/100);
            }
        }
    }
}
