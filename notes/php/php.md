# Must-Knows - PHP
## Intro
* Create by Rasmus Lerdorf in 1994
* PHP is a recursive acronym that means "PHP Hypertext Preprocessor"
* Interpreted

## Type system
* **Dynamic** (weak-typed), as type-checking is performed at runtime
* **Nominal**, as the name of the class determines the type of an object, like in C#; So, *it's **not** Duck-typed*
* **Type juggling**: PHP does not support explicit type definition in variable declaration; i.e. If a string value is assigned to variable `$var`, `$var` becomes a string
* **Type coercion**: Automatic conversion of values from one data type to another, such as strings to numbers; e.g. `is_numeric("5.6")` will return true (like JavaScript)
* **Type declarations**: Can be added to function arguments, return values and, since v7.4, class properties

## Variables
### Types
1. String
1. Integer
1. Float
1. Boolean
1. Null
1. Array
1. Object
1. Resource

### Declaration
```php
$name = 'Jorge';
$age = 41;
$isMale = true;
$height = 1.81;
$salary = null;
```

## Constants
```php
define('PI', 3.14);
echo PI;
var_dump(defined('PI')); // true
echo PHP_INT_MAX; // 9223372036854775807
```

Predefined constants: https://www.php.net/manual/en/reserved.constants.php.

## Associative arrays
PHP-specific type of arrays that use named keys that you assign to them:
```php
$age = array("Jorge" => 41, "Pau" => 42, "Male" => 4);
```

## Equality operators
Same as JavaScript:
* `==` just checks the values, not the types
* `===` values and types

## Superglobals
Predefined variables available in all scopes, such as `$_SERVER`.