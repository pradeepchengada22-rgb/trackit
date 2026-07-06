from fastapi import FastAPI
from pydantic import BaseModel
from fastapi.middleware.cors import CORSMiddleware
app=FastAPI()
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],      # For development only
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)
class ExpenseCreate(BaseModel):
    name:str
    amount:int
    category:str
class Expense(BaseModel):
    id:int
    name:str
    amount:int
    category:str
nid=1
expenses=[]
@app.get("/")
def home():
    return {"message": "welcome to tracit"}
@app.post("/expenses")
def add_expenses(expensecreate:ExpenseCreate):
    global nid
    tempexp=Expense(
        id=nid,
        name=expensecreate.name,
        amount=expensecreate.amount,
        category=expensecreate.category
    )
    expenses.append(tempexp)
    nid += 1
    return {"message": "ExpenseCreate added successfully", "Expense": tempexp}
@app.get("/expenses")
def send_expenses():
    return expenses
@app.delete("/expenses/{id}")
def delete_expense(id:int):
    for i in range(len(expenses)):
        if expenses[i].id==id:
            expenses.pop(i)
            return {"message": "Expense deleted successfully"}
    return {"message": "Expense not found"}
@app.put("/expenses/{id}")
def update_expense(id:int,expensecreate:ExpenseCreate):
    for i in range(len(expenses)):
        if(expenses[i].id==id):
            expenses[i].name=expensecreate.name
            expenses[i].amount=expensecreate.amount
            expenses[i].category=expensecreate.category
            return {"message": "Expense updated successfully", "Expense": expenses[i]}
    return {"message": "Expense not found"} 
