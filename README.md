# DSA-2040 Practical Exam Project

## Overview

This project demonstrates a complete data warehousing and data mining workflow using a retail dataset. It covers:
- Data warehouse design and schema illustration
- ETL (Extract, Transform, Load) process implementation
- OLAP queries and visualization
- Data mining tasks: preprocessing, clustering, classification, and market basket analysis
- Analytical reports and visualizations

The project is organized into two main sections:
- **Section 1: Data Warehousing**
- **Section 2: Data Mining**

Each section contains Jupyter notebooks, SQL scripts, images, and markdown reports to guide you through the process and results.

---

## Section 1: Data Warehousing

### 1. Data Warehouse Design
- **Files:**
  - `dw-design.sql`: SQL script for creating the warehouse schema
  - `explanation.txt`: Text explanation of the schema
  - `schema illustration.PNG`: Visual diagram of the schema

#### How to Use:
- Open `dw-design.sql` in any SQL editor to view or execute the schema creation statements.
- Refer to `explanation.txt` and `schema illustration.PNG` for understanding the design.

### 2. ETL Process Implementation
- **Files:**
  - `etl_retail.ipynb`: Jupyter notebook for ETL steps
  - `Online Retail.csv`: Source data
  - `retail_dw.db`: SQLite database created by the ETL process
  - `data preview.PNG`, `table of contents.PNG`: Visual aids

#### How to Run:
1. Open `etl_retail.ipynb` in VS Code or Jupyter.
2. Run each cell in order:
   - Loads and cleans the CSV data
   - Handles missing values and outliers
   - Calculates new columns (e.g., TotalSales)
   - Loads data into SQLite warehouse tables
3. The database `retail_dw.db` will be created/updated with dimension and fact tables.

### 3. OLAP Queries and Analysis
- **Files:**
  - `olap_queries.sql`: SQL queries for roll-up, drill-down, and slice operations
  - `olap_visualization.ipynb`: Notebook for visualizing OLAP results
  - `analysis.md`: Analytical report
  - `visalization.PNG`: Example chart

#### How to Run:
1. **Run OLAP Queries:**
   - Use DB Browser for SQLite, VS Code SQLite extension, or command line:
     ```powershell
     "C:\Users\rosel\Downloads\sqlite-tools-win-x64-3500400\sqlite3.exe" "Section 1 Data Warehousing\Task 2 ETL Process Implementation\retail_dw.db" < "Section 1 Data Warehousing\Task 3 OLAP Queries and Analysis\olap_queries.sql"
     ```
   - View results in your SQL client or terminal.
2. **Visualize Results:**
   - Open `olap_visualization.ipynb` and run the cells to generate and save charts (e.g., sales by country).
   - Images are saved in the folder and can be viewed directly.
3. **Read Analysis:**
   - Open `analysis.md` for insights and business implications.

---

## Section 2: Data Mining

### 1. Preprocessing
- **Files:**
  - `preprocessing_iris.ipynb`: Notebook for loading, cleaning, and normalizing the Iris dataset
  - `images/`: Contains visualizations (boxplot, heatmap, pairplot, etc.)

#### How to Run:
1. Open `preprocessing_iris.ipynb`.
2. Run all cells to:
   - Load and clean the Iris data
   - Normalize features
   - Visualize distributions and correlations
   - Save images to the `images/` folder

### 2. Clustering
- **Files:**
  - `clustering_iris.ipynb`: Notebook for K-Means clustering
  - `images/iris_kmeans_clusters.png`, `elbow_curve.png`, etc.
  - `reports/analysis_clustering.md`: Analytical report

#### How to Run:
1. Open `clustering_iris.ipynb`.
2. Run all cells to:
   - Load preprocessed data
   - Apply K-Means clustering (k=3)
   - Compare clusters to actual species using Adjusted Rand Index (ARI)
   - Visualize clusters and elbow curve
   - Images are saved in `images/`
3. Read `reports/analysis_clustering.md` for cluster quality and business applications.

### 3. Classification
- **Files:**
  - `mining_iris_basket.ipynb`: Notebook for Decision Tree and KNN classification, and market basket analysis
  - `images/plot_tree.png`: Decision tree visualization
  - `reports/classification_analysis.md`: Analytical report

#### How to Run:
1. Open `mining_iris_basket.ipynb`.
2. Run all cells to:
   - Train and evaluate Decision Tree and KNN classifiers
   - Compare metrics (accuracy, precision, recall, F1-score)
   - Visualize the decision tree
   - Perform market basket analysis using synthetic transactions
   - Discover association rules and print top rules
3. Read `reports/classification_analysis.md` for implications of discovered rules (e.g., retail recommendations).

---

## Requirements

- Python 3.8+
- Jupyter Notebook or VS Code with Python extension
- SQLite and SQLite tools (for SQL queries)
- Required Python packages:
  - pandas
  - numpy
  - scikit-learn
  - matplotlib
  - seaborn
  - mlxtend

Install packages using:
```powershell
pip install pandas numpy scikit-learn matplotlib seaborn mlxtend
```

---

## Project Structure

```
Section 1 Data Warehousing/
  Task 1 Data Warehouse Design/
    dw-design.sql
    explanation.txt
    schema illustration.PNG
  Task 2 ETL Process Implementation/
    etl_retail.ipynb
    Online Retail.csv
    retail_dw.db
    data preview.PNG
    table of contents.PNG
  Task 3 OLAP Queries and Analysis/
    olap_queries.sql
    olap_visualization.ipynb
    analysis.md
    visalization.PNG
Section 2 Data Mining/
  preprocessing_iris.ipynb
  clustering_iris.ipynb
  mining_iris_basket.ipynb
  images/
    boxplot.PNG
    correlation heatmap.png
    elbow_curve.png
    iris_kmeans_clusters.png
    k-means clustering.png
    pairplot.png
    plot_tree.png
    visualized clusters.png
  reports/
    analysis_clustering.md
    classification_analysis.md
```

---

## How to Run Everything (Summary)

1. **Data Warehouse:**
   - Run ETL notebook to create warehouse
   - Run OLAP SQL and visualization notebook
2. **Data Mining:**
   - Run preprocessing notebook
   - Run clustering notebook
   - Run classification and basket analysis notebook
3. **View Reports and Images:**
   - Open markdown files in `reports/`
   - View images in `images/` and PNGs in each section

---

## Troubleshooting
- If you encounter missing package errors, install them using pip.
- Ensure you run notebooks in order for each section.
- For SQL, make sure the database path matches your folder structure.
- For any issues, check the markdown reports for explanations and context.

---

## Author

Created by Ziza Maranga (Student ID: 613)

---

## License

This project is for educational purposes and may be reused or modified for learning and research.
