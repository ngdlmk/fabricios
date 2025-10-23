import UIKit

@objc(ImageNativeSwift)
class ImageNativeSwift: UIView {
    private let imageView = UIImageView()

    @objc override init(frame: CGRect) {
        super.init(frame: frame)
        //backgroundColor = .orange
        imageView.contentMode = .scaleAspectFit
        imageView.image = UIImage(systemName: "photo")
        addSubview(imageView)
    }

    @objc required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        imageView.frame = bounds
        backgroundColor = .orange
    }

    @objc func setImageURL(_ urlString: String) {
        guard let url = URL(string: urlString) else { return }
        URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
            guard let data, let img = UIImage(data: data) else { return }
            DispatchQueue.main.async { self?.imageView.image = img }
        }.resume()
    }
}
