## Part 1: Positive Number with Modifier and Getter Functions

### Code
```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PositiveNumber {
    uint public myNumber;

    function setNumber(uint _newNumber) public {
        require(_newNumber > 0, "Number must be positive");
        myNumber = _newNumber;
    }

    function getNumber() public view returns (uint) {
        return myNumber;
    }
}

## Part 2: Simple To Do List


// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract TodoList {
    struct Todo {
        string activity;
        bool completed;
    }

    Todo[] public todos;

    function addActivity(string memory _activity) public {
        todos.push(Todo({
            activity: _activity,
            completed: false
        }));
    }

    function viewTodos() public view returns (Todo[] memory) {
        return todos;
    }

    function markCompleted(uint _index) public {
        require(_index < todos.length, "Invalid todo index");
        todos[_index].completed = true;
    }
}

## Part 3: Difference Between Struct and Mapping (with Example)
Code


// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract StructVsMappingExample {
    struct Person {
        string name;
        uint age;
        address wallet;
    }

    Person[] public people;

    mapping(address => uint) public balances;

    function addPerson(string memory _name, uint _age, address _wallet) public {
        people.push(Person({
            name: _name,
            age: _age,
            wallet: _wallet
        }));
    }

    function setBalance(address _account, uint _amount) public {
        balances[_account] = _amount;
    }

    function getBalance(address _account) public view returns (uint) {
        return balances[_account];
    }

    // Key conceptual explanation:
    // STRUCT → custom composite data type (groups fields)
    // MAPPING → key-value dictionary with O(1) lookup
}
