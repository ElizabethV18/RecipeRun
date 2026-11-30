//
//  ViewController.swift
//  RecipeRun
//
//  Created by Elizabeth Vaca on 10/16/26.
//

import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    let appTitleLabel = UILabel()
    let recentlyAddedLabel = UILabel()
    
    let scrollView = UIScrollView()
    let contentView =  UIView()
    
    let tableView = UITableView()
    var recipes: [RecipeItem] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupConstraints()
        
        navigationItem.backButtonTitle = "Back"
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        recipes = RecipeManager.shared.getRecipes()
        tableView.reloadData()
    }
    
    func setupUI() {
        
        contentView.translatesAutoresizingMaskIntoConstraints = false
        
        appTitleLabel.text = "RecipeRun"
        appTitleLabel.font = UIFont.boldSystemFont(ofSize: 32)
        appTitleLabel.textColor = .systemGreen
        
        appTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        recentlyAddedLabel.text = "Recently Added"
        recentlyAddedLabel.font = UIFont.boldSystemFont(ofSize: 15)
        recentlyAddedLabel.textColor = .black
        
        recentlyAddedLabel.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(appTitleLabel)
        view.addSubview(recentlyAddedLabel)
        view.addSubview(tableView)
        
        tableView.delegate = self
        tableView.dataSource = self
        
        tableView.register(RecipeCardCell.self,
                           forCellReuseIdentifier: "RecipeCell")
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.rowHeight = 140
    }
    
    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        return min(recipes.count, 3)
    }
    
    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "RecipeCell",
                                                 for: indexPath)
        as! RecipeCardCell
        
        let newestRecipes = recipes.suffix(3).reversed()
        let recipeArray = Array(newestRecipes)
        
        let recipe = recipeArray[indexPath.row]
        cell.configure(with: recipe)
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        let newestRecipes = recipes.suffix(3).reversed()
        let recipeArray = Array(newestRecipes)
        let selectedRecipe = recipeArray[indexPath.row]
        
        let detailVC = RecipeDetailViewController()
        detailVC.recipe = selectedRecipe
        
        navigationController?.pushViewController(detailVC, animated: true)
    }
    
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let deleteAction = UIContextualAction(style: .destructive, title: "Delete") { [weak self] (_, _, completionHandler) in guard let self = self else {return}
            
            let newestRecipes = self.recipes.suffix(3).reversed()
            let recipeArray = Array(newestRecipes)
            let recipeToDelete = recipeArray[indexPath.row]
            
            RecipeManager.shared.deleteRecipe(recipeToDelete)
            
            self.recipes = RecipeManager.shared.getRecipes()
            self.tableView.reloadData()
            
            completionHandler(true)
        }
        return UISwipeActionsConfiguration(actions: [deleteAction])
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            appTitleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 0),
            appTitleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            recentlyAddedLabel.topAnchor.constraint(equalTo: appTitleLabel.bottomAnchor, constant: 20),
            recentlyAddedLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            tableView.topAnchor.constraint(equalTo: recentlyAddedLabel.bottomAnchor, constant: 10),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)])
    }
}

