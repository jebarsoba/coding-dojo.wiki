# Must-Knows - JavaScript - Prototypes
> _Mechanism by which objects in JavaScript inherit features from one another._ That's why JavaScript is described as a __prototype-based laguage__.

The object and its prototype are connected through the `__proto__` property.

> All objects in JavaScript are instances of Object (_except when deliberately prevented_).

## Object
* One of the JavaScript's data types
* Stores keyed collections

## Prototype chain
* An object's prototype object may also have a prototype object, which it inherits features from, and so on
* Changes to Object.prototype are seen by all objects (except when the properties or methods are overriden)
* Methods and properties are accessed by ___walking up the chain___

### Example: Walking up the prototype chain
Constructor function def:
```JavaScript
function Person(first, last) {
    this.name = {
        'first': first,
        'last': last
    };
}
```

Instance creation:
```JavaScript
let person1 = new Person('Bob', 'Smith');
```

__person1__ _Inherits from prototype >_ __Person__ _Inherits from prototype >_ __Object__

If we call `person.valueOf()`:
* The engine checks if `person1` has a `valueOf` method
* As it does not, it checks if `Person` has it
* As it does not, it checks if `Object` has it, and as it does, the method is called!

> _The `prototype` property is basically a bucket for storing properties and methods that we want to be inherited by objects further down the prototype chain_

Sources
- https://developer.mozilla.org/en-US/docs/Learn/JavaScript/Objects/Object_prototypes
- https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Object