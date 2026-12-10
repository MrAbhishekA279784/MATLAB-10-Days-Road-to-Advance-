# 📅 Day 03 – Matrix Operations, Data Handling & Engineering Computing

### MATLAB: 10 Days – Road to Advance 🚀

Welcome to **Day 03** of my 10-day MATLAB learning journey!

Today's session focused on matrix manipulation, mathematical operations, statistical analysis, Excel data handling, complex matrix arithmetic, and Simulink model exploration.

The objective was to understand how MATLAB handles structured numerical data and how these operations can be applied to engineering problems.

---

## 🎯 Learning Objectives

By the end of Day 03, the following concepts were practised:

- Creating different types of matrices.
- Performing matrix operations and mathematical calculations.
- Understanding matrix indexing and slicing.
- Extracting specific rows, columns, and submatrices.
- Calculating sum, mean, maximum and minimum values.
- Working with diagonal, identity, magic and symmetric matrices.
- Importing Excel datasets into MATLAB.
- Converting tables into numerical arrays.
- Performing complex matrix arithmetic.
- Exploring Simulink models and signal-based systems.

---

## 📚 Topics Covered

### 1. Matrix Creation and Initialization

Understanding MATLAB's built-in matrix creation functions.

| Function | Purpose |
|---|---|
| `zeros()` | Creates a matrix filled with zeros |
| `ones()` | Creates a matrix filled with ones |
| `eye()` | Creates an identity matrix |
| `diag()` | Creates or extracts diagonal elements |
| `rand()` | Generates random decimal values |
| `randi()` | Generates random integers |
| `magic()` | Generates a magic square matrix |

### 2. Matrix Arithmetic and Operations

- Matrix addition and subtraction.
- Matrix multiplication.
- Matrix manipulation.
- Sum of matrix elements.
- Row-wise and column-wise operations.
- Operations on selected matrix elements.

### 3. Matrix Indexing and Slicing

Learning how to access specific elements and sections of matrices.

Examples:

```matlab
A(2,3)       % Access element at row 2, column 3
A(2,:)       % Select entire second row
A(:,3)       % Select entire third column
A(2:4,3:5)   % Extract a submatrix
```

### 4. Statistical Operations

| Function | Application |
|---|---|
| `sum()` | Calculates sum |
| `mean()` | Calculates average |
| `max()` | Finds maximum value |
| `min()` | Finds minimum value |
| `trace()` | Calculates sum of diagonal elements |
| `size()` | Returns matrix dimensions |
| `ind2sub()` | Converts linear index into row and column indices |

### 5. Special Matrix Operations

- Diagonal matrix creation.
- Magic square matrix operations.
- Symmetric matrix verification.
- Matrix trace calculation.
- Mean centering of numerical data.

### 6. Excel Data Integration

- Importing Excel files into MATLAB.
- Working with spreadsheet data.
- Converting tables into numerical arrays using `table2array()`.
- Accessing individual columns.
- Extracting selected rows.
- Performing statistical calculations on imported datasets.

### 7. Complex Matrix Arithmetic

Working with matrices containing complex numbers.

Concepts include:

- Complex number representation.
- Matrix transpose.
- Non-conjugate transpose using `.'`.
- Matrix inverse using `inv()`.
- Arithmetic involving complex matrices.

---

## 💻 MATLAB Source Codes

The `Codes` folder contains the following programs:

| File | Description |
|---|---|
| `01_matrix_creation_and_sum_operations.m` | Matrix initialization and sum operations |
| `02_excel_import_and_matrix_statistics.m` | Excel importing, matrix extraction and statistical calculations |
| `03_complex_matrix_arithmetic.m` | Complex matrix operations, transpose and inverse |

### Assignment Solutions

The `Assignments` folder contains the Day 03 test solutions.

**Test Coverage:**

| Question | Topic |
|---|---|
| Q1 | Special Matrices & Basic Arithmetic |
| Q2 | Random Matrices & Sub-matrix Extraction |
| Q3 | Diagonal Matrix & Row/Column Statistics |
| Q4 | Finding Maximum Values & Coordinates |
| Q5 | Selective Slicing & Aggregations |
| Q6 | Excel Data Conversion & Sub-matrix Limits |
| Q7 | Table Column Access & Row Slicing |
| Q8 | Trace of a Magic Square |
| Q9 | Symmetric Matrix Verification |
| Q10 | Mathematics – Mean Centering Data |

**Total: 10 Practical Questions**

---

## 📊 Excel Datasets

The `Data` folder contains the supporting Excel workbooks.

| Dataset | Description |
|---|---|
| `Book1.xlsx` | Numerical dataset containing multiple data columns |
| `SalesTable.xlsx` | Sales dataset containing Order ID, Units Sold, Unit Price, Discount, Revenue and Profit |
| `signal_time_series_data.xlsx` | Sample time-series dataset containing time and signal values |

### Importing Excel Data into MATLAB

The following commands demonstrate how to import the datasets:

```matlab
Book1 = readtable(fullfile("Data","Book1.xlsx"));

SalesTable = readtable( ...
    fullfile("Data","SalesTable.xlsx"), ...
    "Sheet","SalesTable");
```

The imported variables can then be accessed through the MATLAB Workspace.

**Note:** The MATLAB programs require the corresponding Excel datasets to be imported with the expected variable names.

---

## ⚙️ Simulink Model

The `Simulink-Models` folder contains:

`wireless_data_transmit_model.slx`

This is a Simulink model included as part of the Day 03 learning materials.

The model contains signal-generation and signal-routing elements, including:

- Ramp sources.
- Sine Wave sources.
- Step inputs.
- Bus Creator.
- Bus Selector.
- Goto and From blocks.
- Scope blocks.
- Display blocks.

The model can be opened in MATLAB Simulink for further exploration.

---

## 📂 Repository Structure

```text
Day-03-Matrix-Operations/
│
├── README.md
│
├── Codes/
│   ├── 01_matrix_creation_and_sum_operations.m
│   ├── 02_excel_import_and_matrix_statistics.m
│   └── 03_complex_matrix_arithmetic.m
│
├── Assignments/
│   └── day_03_matrix_operations_test_solutions.m
│
├── Data/
│   ├── Book1.xlsx
│   ├── SalesTable.xlsx
│   └── signal_time_series_data.xlsx
│
└── Simulink-Models/
    └── wireless_data_transmit_model.slx
```

---

## 🛠️ Software Requirements

- MATLAB.
- Microsoft Excel or compatible spreadsheet software.
- Simulink for opening and running the supplied `.slx` model.

Some functionality may depend on the installed MATLAB products and toolboxes.

---

## 🧠 Key Learnings

Day 03 helped strengthen my understanding of:

- Matrix manipulation and numerical computing.
- Extracting and processing specific matrix elements.
- Applying statistical functions to numerical datasets.
- Working with Excel data inside MATLAB.
- Handling complex-valued matrices.
- Understanding the structure of a Simulink model.

These concepts are useful foundations for further learning in engineering computation, robotics, mathematical modelling and simulation.

---

## ✅ Learning Progress

| Day | Status |
|---|---|
| Day 01 – MATLAB Fundamentals | ✅ Completed |
| Day 02 | ⏳ Pending Documentation |
| Day 03 – Matrix Operations & Data Handling | ✅ Completed |
| Day 04–10 | 🔄 Documentation in Progress |

---

## ⭐ About This Project

This repository documents my 10-day MATLAB learning journey as part of my college training.

The purpose is to share practical implementations, assignments, datasets and learning resources so that other beginners can follow along and learn MATLAB.

**Learn. Practice. Build. Share.**

Thanks for visiting!

⭐ If you find this repository helpful, consider giving it a star.
