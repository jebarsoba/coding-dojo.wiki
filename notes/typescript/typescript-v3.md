# Must-Knows - TypeScript - Fundamentals
# Introduction
* References:
  * Course website: https://www.typescript-training.com/course/fundamentals-v3
  * Official TypeScript website: https://www.typescriptlang.org/
> Syntactic superset of JavaScript
* Compiles to readable JavaScript
* Its goal is to add types to JavaScript
* Three parts:
  * Language
  * Language Server
  * Compiler
* **Benefits:**
  * Makes the author's intent more clear  
    E.g. This does not tell if it's numerical addition or string concatenation.
    ```typescript
    function add(a, b) { return a + b;}
    ```

    But this one does:
    ```typescript
    function add(a: string, b: string) { return a + b;}
    ```
  * Moves some errors from runtime to compile time
  * Autocomplete like the one we have in C#; Where you can get suggestions based on the behaviour of an abject

## Setup
* Files:
    * `package.json`
        ```json
        {
            "devDependencies": {
                "typescript: "^4.5"
            },
            "scripts": {
                "dev": "tsc --watch --preserveWatchOutput"
            }
        }
        ```
    * `tsconfig.json`
        ```json
        {
            "compilerOptions": {
                "outDir": "dist", // Where to put the .ts files
                "target": "ES3",
                "declaration": true // Generate declaration files (.d.ts)
            },
            "include": ["src"] // Which files to compile
        }
        ```
* Summary:
    * `.ts`: code that runs + type info
        * `.js`: code that runs
        * `.d.ts`: type info
    > *If we set target as `ES2017`, the .ts and .js files look almost identical, except for the types*

## Variables
* With `let age = 6`, TypeScript **infers** that age is a number (*unlike C#*)
  > From this point on, the compiler won't let us do `age = "not a number`; *This is one example of what's TypeScript designed for*
* `const age = 6` is not a number, but a **literal type**; Because:
  * `const` cannot be reassigned
  * `number` is an *inmutable* value type, unlike `array`, which is a value type you can push things to (bcs it's *mutable*)

## Types
* `any` is the most flexible type in TypeScript, *like the vanilla JavaScript variable rules*
  > _Whatever type you like `|` any is any!_
* `let endTime: Date` has a **type annotation**, *to enforce types*
> When I define return types like this `function add(a: number, b: number): number {}`, I state my intentions upfront; i.e. When we're declaring the function, and not when we're using it
* To type an car  `Object` like "2002 Toyota Corolla" we can do:
  ```typescript
  {
      make: string
      model: string
      year: number
      chargeVoltage?: number // Optional
  }
  ```
> We can use an `if (typeof car.chargeVoltage !== "undefined"`) as a **Type guard**, and TypeScript compiler will know that inside that branch of code, chargeVoltage is a number
* The TypeScript compiler provides **Excess property checking**, to ensure we don't pass extra properties that will not be safely accessible from inside the function
* To declare dictionary we can use the **Index signature**:
  ```typescript
  {
      const phones: {
          [k: string]: {
              country: string
              area: string
              number: string
          } | undefined // This prevents us from writing things like phones.fax...
      } = {}
  }
  ```
* **Array types** are as easy as adding `[]` after the array's member type, like `string[]`
* **Tuples** can be defined like `let myCar: [number, string, number]`, where we define the type we expect for each position
* **Union type** is like *OR for types*. e.g. `function flipCoin(): "heads" | "tails" {}`, or
  ```typescript
    const result: Error | {
        name: string;
        email: string;
    }
    // result.name will compile; But result.email will not, as email does not exist in Error
    // So, we can only access the guaranteed stuff, whether it's an Error or that specific Object
  ```
  * We can use *type guards* to narrow down and increase specificity like:
    ```typescript
    if (result instanceOf Error) {
        // result.name will compile, but result.email will not...
    }
    else {
        // result.email will compile here!
    }
    ```
  * **Discriminated or "tagged" union type**: Combine the use of type guards and a discriminating key, to switch between different possibilities; Suppose we have a "tuple" return type like:
    ```typescript
    function maybeGetUserInfo():
      | ["error", Error]
      | ["success", { name: string; email: string  }] {}

    const outcome = maybeGetUserInfo();
    if (outcome[0] === "error") {
        // outcome is an error...
    } else {
        // outcome is the user info object...
    }
    ```
    > *Here TypeScript understands that if `outcome` has the "error" string on its first position, the tuple is definitely of type `["error", Error]`*
* **Intersection type** is like *AND for types*; e.g.:
  ```typescript
  function makeWeek(): Date & { end: Date } {
      // do stuff...
      
      return { ...start, end }; // start is a Date, and end too...
    }

  const thisWeek = makeWeek();
  thisWeek.toISOString();
  thisWeek.end.toISOString();
  ```
*  **Type aliases**:
  * Allow us to give more meaningful names to our types (*semantic*)
  * Define types in a single place
  * Use export/import
    ```typescript
    // types.ts
    export type UserContactInfo = {
        name: string
        email: string
    }

    //utilities.ts
    import {UserContactInfo } from "./types"

    function printContactInfo(info: UserContactInfo) {}
    ```
  * **Inheritance-like implementation**, by combining a *type alias* and an *intersection type*: Combine existing types with new behavior
   ```typescript
   type SpecialDate = Date & { getReason(): string }
   ```
* **Interfaces**: A way of defining an *object type*; An *object type* looks like a "class instance"
  * **Inheritance**:
    * **extends**: Describes inheritance between "like" things
      * Classes can extend from other classes
      * Interfaces can extend from other interfaces
    * **implements**: Describes inheritance between "unlike" things
      * Classes can implement interfaces
      ```typescript
      interface AnimalLike {
          eat(food): void
      }

      class Dog implements AnimalLike {
          eat(food) {}

          bark() { return "woof" }
      }
      ```
      > Interfaces are a great way to define *contracts* between things
  * *Interfaces in TypeScript are open*:
    ```typescript
    interface AnimalLike {
        isAlive(): boolean
    }

    function feed(animal: AnimalLike) {

    }

    // Second declaration with same name!
    interface AnimalLike {
        eat(food): void
    }
    ```

    We could "augment" the global Window interface like this:
    ```typescript
    window.document // existing
    window.exampleProperty = 42 // new

    interface Window {
        exampleProperty: number
    }
    ```
* **Recursive types**:
  ```typescript
  type NestedNumbers = number | NestedNumbers[]

  const val: NestedNumbers = [3, 4, [5, 6, [7]], 221]
  ```
* Exercise / example on how to describe JSON using types:
```typescript
// @errors: 2578
type JSONObject = { [k: string]: JSONValue }
type JSONArray = JSONValue[]
type JSONValue = number | string | boolean | null | JSONObject | JSONArray

////// DO NOT EDIT ANY CODE BELOW THIS LINE //////
function isJSON(arg: JSONValue) { }

// POSITIVE test cases (must pass)
isJSON("hello")
isJSON([4, 8, 15, 16, 23, 42])
isJSON({ greeting: "hello" })
isJSON(false)
isJSON(true)
isJSON(null)
isJSON({ a: { b: [2, 3, "foo"] } })

// NEGATIVE test cases (must fail)
// @ts-expect-error
isJSON(() => "")
// @ts-expect-error
isJSON(class { })
// @ts-expect-error
isJSON(undefined)
// @ts-expect-error
isJSON(new BigInt(143))
// @ts-expect-error
isJSON(isJSON)
```

## Functions
* **Call signatures**:
  ```typescript
  // With interfaces...
  interface TwoNumberCalculation {
    (x: number, y: number): number
  }

  // With types...
  type TwoNumberCalc = (x: number, y: number) => number

  const add: TwoNumberCalculation = (a, b) => a + b

  const subtract: TwoNumberCalc = (a, b) => a - b
  ```
> _The return value of a void function is intended to be ignored_; On the other hand, if we use `undefined` as a return type instead, then the compiler will specifically expect an `undefined` to be returned