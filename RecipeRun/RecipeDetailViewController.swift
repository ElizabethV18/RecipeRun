import UIKit

class RecipeDetailViewController: UIViewController {
    var recipe: RecipeItem!
    
    let scrollView = UIScrollView()
    let contentView = UIView()
    
    let imageView = UIImageView()
    let titleLabel = UILabel()
    let detailsLabel = UILabel()
    let ingredientsTitleLabel = UILabel()
    let ingredientsBodyLabel = UILabel()
    let instructionsTitleLabel = UILabel()
    let instructionsBodyLabel = UILabel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupUI()
        populateData()
        setupNavigationMenu()
    }
    
    func setupUI() {
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 15
        imageView.backgroundColor = .lightGray
        imageView.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(imageView)
        
        titleLabel.font = UIFont.boldSystemFont(ofSize: 28)
        titleLabel.numberOfLines = 0
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(titleLabel)
        
        detailsLabel.font = UIFont.systemFont(ofSize: 14)
        detailsLabel.textColor = .gray
        detailsLabel.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(detailsLabel)
        
        ingredientsTitleLabel.text = "Ingredients"
        ingredientsTitleLabel.font = UIFont.boldSystemFont(ofSize: 20)
        ingredientsTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(ingredientsTitleLabel)
        
        ingredientsBodyLabel.font = UIFont.systemFont(ofSize: 16)
        ingredientsBodyLabel.numberOfLines = 0
        ingredientsBodyLabel.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(ingredientsBodyLabel)
        
        instructionsTitleLabel.text = "Instructions"
        instructionsTitleLabel.font = UIFont.boldSystemFont(ofSize: 20)
        instructionsTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(instructionsTitleLabel)
        
        instructionsBodyLabel.font = UIFont.systemFont(ofSize: 16)
        instructionsBodyLabel.numberOfLines = 0
        instructionsBodyLabel.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(instructionsBodyLabel)
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
            imageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            imageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            imageView.heightAnchor.constraint(equalToConstant: 200),
            
            titleLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 20),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            detailsLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 10),
            detailsLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            
            ingredientsTitleLabel.topAnchor.constraint(equalTo: detailsLabel.bottomAnchor, constant: 30),
            ingredientsTitleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            
            ingredientsBodyLabel.topAnchor.constraint(equalTo: ingredientsTitleLabel.bottomAnchor, constant: 10),
            ingredientsBodyLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            ingredientsBodyLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            instructionsTitleLabel.topAnchor.constraint(equalTo: ingredientsBodyLabel.bottomAnchor, constant: 30),
            instructionsTitleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            
            instructionsBodyLabel.topAnchor.constraint(equalTo: instructionsTitleLabel.bottomAnchor, constant: 10),
            instructionsBodyLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            instructionsBodyLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            instructionsBodyLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -50)])
    }
    
    func populateData() {
        titleLabel.text = recipe.title
        detailsLabel.text = "⏱️ \(recipe.cookTime) mins 👤 \(recipe.servings) servings"
        ingredientsBodyLabel.text = recipe.ingredients
        instructionsBodyLabel.text = recipe.instructions
    }
    
    func setupNavigationMenu() {
        let editAction = UIAction(title: "Edit Recipe", image: UIImage(systemName: "pencil")) { [weak self] _ in
            self?.editRecipeTapped()
        }
        
        let addToListAction = UIAction(title: "Add to List", image: UIImage(systemName: "list.badge.plus")) { [weak self] _ in
            self?.addToListTapped()
        }
        
        let addToGroceryAction = UIAction(title: "Add to Grocery List", image: UIImage(systemName: "cart.badge.plus")) { [weak self] _ in
            guard let self = self else { return }
            
            GroceryManager.shared.addIngredientsToGroceryList(from: self.recipe)
            
            let alert = UIAlertController(title: "Added!", message: "Ingredients added to your Grocery List.", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            self.present(alert, animated: true)
        }
        
        let deleteAction = UIAction(title: "Delete Recipe", image: UIImage(systemName: "trash"), attributes: .destructive) { [weak self] _ in
            self?.deleteRecipeTapped()
        }
        
        let menu = UIMenu(title: "", children: [editAction, addToListAction, addToGroceryAction, deleteAction])
        
        let menuButton = UIBarButtonItem(image: UIImage(systemName: "ellipsis"), menu: menu)
        navigationItem.rightBarButtonItem = menuButton
    }
    
    func addToListTapped() {
        var currentLists = RecipeManager.shared.getLists()
        let alert = UIAlertController(title: "Add to Lists", message: "Where would you like to save this?", preferredStyle: .actionSheet)
        
        for (index, list) in currentLists.enumerated() {
            let action = UIAlertAction(title: list.name, style: .default) {  _ in
                
                currentLists[index].recipes.append(self.recipe)
                
                RecipeManager.shared.saveLists(currentLists)
                
                let success = UIAlertController(title: "Saved!", message: "Added to \(list.name)", preferredStyle: . alert)
                
                success.addAction(UIAlertAction(title: "Ok", style: .default))
                self.present(success, animated: true)
            }
            alert.addAction(action)
        }
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        present(alert, animated: true)
    }
    
    func deleteRecipeTapped() {
        let alert = UIAlertController(title: "Delete Recipe", message: "Are you sure you want to delete this recipe?", preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        
        alert.addAction(UIAlertAction(title: "Delete", style: .destructive) { [weak self] _ in guard let self = self else
            { return }
            
            RecipeManager.shared.deleteRecipe(self.recipe)
            
            self.navigationController?.popViewController(animated: true)
        })
        
        present(alert, animated: true)
    }
    
    func editRecipeTapped() {
        print("Edit tapped for: \(recipe.title)")
    }
}

