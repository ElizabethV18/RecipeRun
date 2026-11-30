//
//  RecipeCardCall.swift
//  RecipeRun
//
//  Created by Elizabeth Vaca on 11/22/26.
//

import UIKit

class RecipeCardCell: UITableViewCell{
    
    let containerView = UIView()
    let recipeTitleLabel = UILabel()
    let recipeDetailsLabel = UILabel()
    let recipeImageView = UIImageView()
    
    override init(style: UITableViewCell.CellStyle,
                  reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
        setupConstraints()
        
        backgroundColor = .clear
        selectionStyle = .none
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        containerView.backgroundColor = .white
        containerView.layer.cornerRadius = 15
        
        containerView.translatesAutoresizingMaskIntoConstraints = false
        
        recipeImageView.contentMode = .scaleAspectFill
        recipeImageView.layer.cornerRadius = 10
        
        recipeImageView.translatesAutoresizingMaskIntoConstraints = false
        
        recipeTitleLabel.font = UIFont.boldSystemFont(ofSize: 18)
        
        recipeTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        recipeDetailsLabel.font =  UIFont.systemFont(ofSize: 12)
        recipeDetailsLabel.textColor = .gray
        
        recipeDetailsLabel.translatesAutoresizingMaskIntoConstraints = false
        
        contentView.addSubview(containerView)
        containerView.addSubview(recipeImageView)
        containerView.addSubview(recipeTitleLabel)
        containerView.addSubview(recipeDetailsLabel)
        
        contentView.backgroundColor = .clear
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -10),
            containerView.heightAnchor.constraint(equalToConstant: 120),
            
            recipeImageView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -10),
            recipeImageView.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 10),
            recipeImageView.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -10),
            recipeImageView.widthAnchor.constraint(equalToConstant: 120),
            
            recipeTitleLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 15),
            recipeTitleLabel.centerYAnchor.constraint(equalTo: containerView.centerYAnchor, constant: -10),
            recipeTitleLabel.trailingAnchor.constraint(equalTo: recipeImageView.leadingAnchor, constant: -10),
            
            recipeDetailsLabel.leadingAnchor.constraint(equalTo: recipeTitleLabel.leadingAnchor),
            recipeDetailsLabel.topAnchor.constraint(equalTo: recipeTitleLabel.bottomAnchor, constant: 8)])
    }
    
    func configure(with recipe: RecipeItem) {
        recipeTitleLabel.text = recipe.title
        
        let cookTimeString = recipe.cookTime == 0 ? "N/A" : "\(recipe.cookTime) mins"
        let servingsString = recipe.servings == 0 ? "N/A" : "\(recipe.servings) servings"
        recipeDetailsLabel.text = "⏱️ \(cookTimeString)      👤 \(servingsString)"
        
        recipeImageView.image = UIImage(systemName: "photo")
        recipeImageView.tintColor = .lightGray
    }
}
