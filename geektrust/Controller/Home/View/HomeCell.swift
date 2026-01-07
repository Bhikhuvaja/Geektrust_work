
import UIKit

class HomeCell: UITableViewCell, NibReusable {

    @IBOutlet weak var imgItem: UIImageView!
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var lblCategory: UILabel!
    @IBOutlet weak var lblDescription: UILabel!
    @IBOutlet weak var lblTitle: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    func cellConfig(model: Product)  {
        lblTitle.text = model.title
        lblPrice.text = String(model.price)
        lblCategory.text = model.category
        lblDescription.text = model.description
        imgItem.setImageUsingKF(string: model.image, placeholder: PlaceHolderImages.noImage ?? UIImage())

    }
    
}
