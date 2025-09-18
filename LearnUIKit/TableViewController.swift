//
//  TableViewController.swift
//  LearnUIKit
//
//  Created by Ramdan on 18/09/25.
//

import UIKit

import SwiftUI

// So this can be used in SwiftUI
struct TableViewControllerRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> TableViewController {
        TableViewController()
    }

    func updateUIViewController(_ uiViewController: TableViewController, context: Context) {
        // No update needed
    }
}

class TableViewController: UIViewController {
    private var tasks = ["Eat", "Drink", "Sleep", "Code"]
    
    private lazy var tableView: UITableView = {
        let tableView = UITableView(frame: CGRect(x: 0, y: 0, width: view.bounds.width, height: view.bounds.height), style: .insetGrouped)
        
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "tasksCell")
        
        return tableView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Tasks"
        view.addSubview(tableView)
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(addTask))
        navigationItem.leftBarButtonItem = UIBarButtonItem(barButtonSystemItem: .edit, target: self, action: #selector(toggleEdit))
        
        // Do any additional setup after loading the view.
    }
    
    @objc func addTask() {
        let alert = UIAlertController(title: "Add task", message: "What is your task?", preferredStyle: .alert)
        alert.addTextField()
        
        let ok = UIAlertAction(title: "OK", style: .default) { _ in
            if let text = alert.textFields?.first?.text {
                self.tasks.append(text)
                self.tableView.insertRows(at: [IndexPath(row: self.tasks.count - 1, section: 0)], with: .automatic)
            }
        }
        
        let cancel = UIAlertAction(title: "Cancel", style: .cancel)
        
        alert.addAction(cancel)
        alert.addAction(ok)
        
        present(alert, animated: true)
    }
    
    @objc func toggleEdit() {
        tableView.setEditing(!tableView.isEditing, animated: true)
        
        if tableView.isEditing {
            navigationItem.leftBarButtonItem = UIBarButtonItem(barButtonSystemItem: .cancel, target: self, action: #selector(toggleEdit))
        } else {
            navigationItem.leftBarButtonItem = UIBarButtonItem(barButtonSystemItem: .edit, target: self, action: #selector(toggleEdit))
        }
    }
    
    @objc func editTask(at index: IndexPath) {
        let alert = UIAlertController(title: "Edit task", message: "What is your task?", preferredStyle: .alert)
        alert.addTextField()
        
        let ok = UIAlertAction(title: "OK", style: .default) { _ in
            if let text = alert.textFields?.first?.text {
                self.tasks[index.row] = text
                self.tableView.reloadRows(at: [index], with: .automatic)
            }
        }
        
        let text = tasks[index.row]
        alert.textFields?.first?.text = text
        
        let cancel = UIAlertAction(title: "Cancel", style: .cancel)
        
        alert.addAction(cancel)
        alert.addAction(ok)
        
        present(alert, animated: true)
    }
}

extension TableViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return tasks.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "tasksCell") else {
            // Handle
            return UITableViewCell()
        }
        
        cell.textLabel?.text = tasks[indexPath.row]
        tableView.dequeueReusableCell(withIdentifier: "tasksCell")
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let delete = UIContextualAction(style: .destructive, title: "Delete") { action, view, success in
            self.tasks.remove(at: indexPath.row)
            self.tableView.deleteRows(at: [indexPath], with: .automatic)
        }
        
        let edit = UIContextualAction(style: .normal, title: "Edit") { action, view, success in
            self.editTask(at: indexPath)
        }
        
        return UISwipeActionsConfiguration(actions: [edit, delete])
    }
    
    func tableView(_ tableView: UITableView, moveRowAt sourceIndexPath: IndexPath, to destinationIndexPath: IndexPath) {
        tasks.swapAt(sourceIndexPath.row, destinationIndexPath.row)
    }
}


