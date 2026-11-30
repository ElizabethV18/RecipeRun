//
//  SavedViewController.swift
//  RecipeRun
//
//  Created by Elizabeth Vaca on 11/27/26.
//

import UIKit

class SavedViewController: UIViewController, UITableViewDelegate,
                           UITableViewDataSource {
    
    
    @IBAction func segmentChanged(_ sender: UISegmentedControl) {
        currentSegmentIndex = sender.selectedSegmentIndex
        tableView.reloadData()
        
        if currentSegmentIndex == 1 {
            navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(addListTapped))
        } else {
            navigationItem.rightBarButtonItem = nil
        }
    }
    
    let tableView = UITableView()
    var savedRecipes: [RecipeItem] = []
    
    var savedLists: [RecipeList] = []
    var currentSegmentIndex = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupConstraints()
        
        navigationItem.backButtonTitle = "Back"
        
        navigationItem.rightBarButtonItem = nil
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        savedRecipes = RecipeManager.shared.getRecipes()
        savedLists = RecipeManager.shared.getLists()
        tableView.reloadData()
    }
    
    @objc func addListTapped() {
        let alert = UIAlertController(title: "New List", message: "Enter a name for your new list", preferredStyle: .alert)
        
        alert.addTextField { (textField) in
            textField.placeholder = "e.g., Summer BBQ"
        }
        
        let saveAction = UIAlertAction(title: "Save", style: .default) { [weak self] _ in guard let self = self, let text = alert.textFields?.first?.text, !text.isEmpty else {return}
            
            var currentLists = RecipeManager.shared.getLists()
            
            currentLists.append(RecipeList(name: text, recipes: []))
            
            RecipeManager.shared.saveLists(currentLists)
            
            self.savedLists = RecipeManager.shared.getLists()
            self.tableView.reloadData()
        }
        
        alert.addAction(saveAction)
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        present(alert, animated: true)
    }
    
    func setupUI() {
        view.addSubview(tableView)
        
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(RecipeCardCell.self, forCellReuseIdentifier: "RecipeCell")
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.rowHeight = 140
        tableView.translatesAutoresizingMaskIntoConstraints = false
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 0),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20)])
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if currentSegmentIndex == 0 {
            return 140
            
        } else {
            return 70
        }
    }
    
    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        if currentSegmentIndex == 0 {
            return savedRecipes.count
        } else {
            return savedLists.count
        }
    }
    
    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if currentSegmentIndex == 0 {
            let cell = tableView.dequeueReusableCell(withIdentifier: "RecipeCell", for: indexPath) as! RecipeCardCell
            let recipe = savedRecipes[indexPath.row]
            cell.configure(with: recipe)
            
            return cell
            
        } else {
            let cell = tableView.dequeueReusableCell(withIdentifier: "ListCell") ??
            UITableViewCell(style: .default, reuseIdentifier: "ListCell")
            
            cell.backgroundColor = .clear
            cell.contentView.backgroundColor = .clear
            cell.selectionStyle = .none
            
            let cardView = UIView()
            cardView.backgroundColor = .white
            cardView.layer.cornerRadius = 15
            
            cardView.translatesAutoresizingMaskIntoConstraints = false
            
            let listLabel = UILabel()
            listLabel.text = savedLists[indexPath.row].name
            listLabel.font = UIFont.systemFont(ofSize: 16)
            listLabel.textColor = .darkGray
            
            listLabel.translatesAutoresizingMaskIntoConstraints = false
            
            cell.contentView.addSubview(cardView)
            cardView.addSubview(listLabel)
            
            NSLayoutConstraint.activate([
                cardView.topAnchor.constraint(equalTo: cell.contentView.topAnchor),
                cardView.leadingAnchor.constraint(equalTo: cell.contentView.leadingAnchor),
                cardView.trailingAnchor.constraint(equalTo: cell.contentView.trailingAnchor),
                cardView.bottomAnchor.constraint(equalTo: cell.contentView.bottomAnchor, constant: -10),
                
                listLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
                listLabel.centerYAnchor.constraint(equalTo: cardView.centerYAnchor)])
            
            return cell
        }
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        if currentSegmentIndex == 0 {
            
            guard indexPath.row < savedRecipes.count else { return }
            let selectedRecipe = savedRecipes[indexPath.row]
            
            let detailVC = RecipeDetailViewController()
            detailVC.recipe = selectedRecipe
            
            navigationController?.pushViewController(detailVC, animated: true)
            
        } else {
            let selectedList = savedLists[indexPath.row]
            
            let listDetailVC = ListDetailViewController()
            listDetailVC.currentList = selectedList
            
            navigationController?.pushViewController(listDetailVC, animated: true)
            
            print ("Tapped a list: \(savedLists[indexPath.row])")
        }
    }
    
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        
        if currentSegmentIndex == 0 {
            let deleteAction = UIContextualAction(style: .destructive, title: "Delete") { [weak self] (_, _, completionHandler) in
                guard let self = self else { return }
                let recipeToDelete = self.savedRecipes[indexPath.row]
                RecipeManager.shared.deleteRecipe(recipeToDelete)
                
                self.savedRecipes = RecipeManager.shared.getRecipes()
                self.tableView.reloadData()
                completionHandler(true)
            }
            return UISwipeActionsConfiguration(actions: [deleteAction])
            
        } else {
            let deleteAction = UIContextualAction(style: .destructive, title: "Delete") { [weak self] (_, _, completionHandler) in
                guard let self = self else { return }
                
                RecipeManager.shared.deleteList(at: indexPath.row)
                
                self.savedLists = RecipeManager.shared.getLists()
                self.tableView.reloadData()
                completionHandler(true)
            }
            return UISwipeActionsConfiguration(actions: [deleteAction])
        }
    }
    
}
