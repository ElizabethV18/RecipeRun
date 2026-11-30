//
//  RecipeCardCall.swift
//  RecipeRun
//
//  Created by Elizabeth Vaca on 11/22/26.
//
import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
let tableView = UITableView()
var recipes: [Recipe] = []

let scrollView = UIScrollView()
let contentView = UIView()

let appTitleLabel = UILabel()
let subtitleLabel = UILabel()

let featuredContainer = UIView()
let featuredTagLabel = UILabel()
let recipeTitleLabel = UILabel()
let recipeDetailsLabel = UILabel()
let recipeImageView = UIImageView()

override func viewDidLoad() {
    super.viewDidLoad()
    setupUI()
    setupConstraints()
}

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
    }

func setupUI() {
    
    scrollView.translatesAutoresizingMaskIntoConstraints = false
    contentView.translatesAutoresizingMaskIntoConstraints = false
    view.addSubview(scrollView)
    
    scrollView.addSubview(contentView)
    
    appTitleLabel.text = "RecipeRun"
    appTitleLabel.font = UIFont.boldSystemFont(ofSize: 32)
    appTitleLabel.textColor = .systemGreen
    appTitleLabel.translatesAutoresizingMaskIntoConstraints = false
    
    featuredTagLabel.text = "Featured"
    featuredTagLabel.font = UIFont.boldSystemFont(ofSize: 12)
    featuredTagLabel.textColor = .gray
    featuredTagLabel.translatesAutoresizingMaskIntoConstraints = false
    
    featuredContainer.backgroundColor = .white
    featuredContainer.layer.cornerRadius = 15
    featuredContainer.translatesAutoresizingMaskIntoConstraints = false
    
    recipeTitleLabel.text = "Fettuccine Alfredo"
    recipeTitleLabel.font = UIFont.boldSystemFont(ofSize: 18)
    recipeTitleLabel.translatesAutoresizingMaskIntoConstraints = false
    
    recipeDetailsLabel.text = "⏱️ 20 mins   👤 4 servings"
    recipeDetailsLabel.font =  UIFont.systemFont(ofSize: 12)
    recipeDetailsLabel.textColor = .gray
    recipeDetailsLabel.translatesAutoresizingMaskIntoConstraints = false
    
    recipeImageView.image = UIImage(named: "fettuccineAlfredo")
    recipeImageView.clipsToBounds = true
    recipeImageView.contentMode = .scaleAspectFill
    recipeImageView.layer.cornerRadius = 10
    recipeImageView.translatesAutoresizingMaskIntoConstraints = false
    
    contentView.addSubview(appTitleLabel)
    contentView.addSubview(featuredTagLabel)
    contentView.addSubview(featuredContainer)
    featuredContainer.addSubview(recipeImageView)
    featuredContainer.addSubview(recipeTitleLabel)
    featuredContainer.addSubview(recipeDetailsLabel)
}
func setupConstraints() {
    NSLayoutConstraint.activate([
        scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
        scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
        scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
        scrollView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
        
        contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
        contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
        contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
        contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
        contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
        
        appTitleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
        appTitleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
        
        featuredTagLabel.topAnchor.constraint(equalTo: appTitleLabel.bottomAnchor, constant: 30),
        featuredTagLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
        
        featuredContainer.topAnchor.constraint(equalTo: featuredTagLabel.bottomAnchor, constant: 10),
        featuredContainer.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
        featuredContainer.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
        featuredContainer.heightAnchor.constraint(equalToConstant: 120),
        
        recipeImageView.trailingAnchor.constraint(equalTo: featuredContainer.trailingAnchor, constant: -10),
        recipeImageView.topAnchor.constraint(equalTo: featuredContainer.topAnchor, constant: 10),
        recipeImageView.bottomAnchor.constraint(equalTo: featuredContainer.bottomAnchor, constant: -10),
        recipeImageView.widthAnchor.constraint(equalToConstant: 120),
        
        recipeTitleLabel.leadingAnchor.constraint(equalTo: featuredContainer.leadingAnchor, constant: 15),
        recipeTitleLabel.centerYAnchor.constraint(equalTo: featuredContainer.centerYAnchor, constant: -10),
        recipeTitleLabel.trailingAnchor.constraint(equalTo: recipeImageView.leadingAnchor, constant: -10),
        
        recipeDetailsLabel.leadingAnchor.constraint(equalTo: recipeTitleLabel.leadingAnchor),
        recipeDetailsLabel.topAnchor.constraint(equalTo: recipeTitleLabel.bottomAnchor, constant: 8)])
}

}
