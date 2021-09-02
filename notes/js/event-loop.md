# Must-Knows - JavaScript - Event loop
> In a nutshell, _“It is what allows a JavaScript engine to perform non-blocking I/O operations, despite the fact that JavaScript is single-threaded, by offloading operations to the system kernel whenever possible”_

JS __concurrency model__ is based on it.  
[[/images/the_javascript_runtime_environment_example.svg]]

## Components of a JS runtime
- __1. Stack__: Function calls form a stack of frames
  - Example:
    - Two functions
      - Function bar, which calls foo
      - Function foo
    - When calling bar, a frame is created with bar’s arguments and local variables
    - When bar calls foo, another frame is created on top of the 1st one
    - When foo returns, the top frame is popped out of the stack
    - When bar returns, the stack is empty
- __2. Heap__: Large unstructured region of memory where objects are allocated
- __3. Queue__:
  - List of messages to be processed
  - Each message has a function, which gets called to handle the message
- __4. Event loop__:
  - _It’s just a while loop_ (that’s how it got its name!)
    ```
    while (queue.waitForMessage()) {
      queue.processNextMessage()
    }
    ```
  - queue.waitForMessage() waits synchronously for a message to arrive
  - queue.processNextMessage() pops the first message from the queue, and processes it completely, before any other one is processed (__“run-to-completion”__)
    - Once a function is running, it cannot be preempted
      - Unlike C#, where a function runs in a thread, and it can be stopped at any point by the engine, to run some other function in another thread
    - Downside is that if a message takes too long, the webapp is unable to process user interactions

> To be more precise, _the JS engine consists of the Stack and the Heap, and the JS runtime, which includes the engine, provides the Queue and the Event loop to make JS concurrent_

## Adding messages to the queue
- In web browsers, a click on an element with a click event handler, will add a message to the queue
- With setTimeout:
  - It has two arguments:
    - A message to add to the queue
    - Minimum time until the message will be pushed into the queue
  - If there is no other messages in the queue, and the stack is empty, the message gets processed after the delay; Otherwise, it will have to wait
- Multiple runtimes: A web worker or an iframe has its own stack, heap and queue; And with method postMessage, one runtime can add messages to the queue of another runtime

> _Based on how the event loop works, __JavaScript never blocks__ (if built correctly of course); I/O, like waiting for a database query to return, is typically performed via an asynchronous function and a callback, and the runtime can still process other things_

## Event loop in Node.JS
The event loop has the following phases:
[[/images/event-loop-node.png]]

In each phase, the event loop…
- Has a FIFO queue of callbacks
- Performs any operations specific to that phase
- Executes the callbacks until the queue is empty or the max is reached
- Moves to the next phase...

### Phases overview
1. __Timers__: executes callbacks scheduled by setTimeout and setInterval
2. __Pending callbacks__: executes I/O callbacks deferred to the next iteration
3. __Idle, prepare__: only used internally
4. _Poll: retrieves new I/O events; executes I/O related callbacks (all except the ones from phases i and ii)_
5. __Check__: executes callbacks scheduled by setImmediate
6. __Close callbacks__: executes close callbacks such as socket.on('close', ...)

Sources
- https://developer.mozilla.org/en-US/docs/Web/JavaScript/EventLoop
- https://nodejs.org/en/docs/guides/event-loop-timers-and-nexttick/#what-is-the-event-loop
- https://javascript.plainenglish.io/how-does-javascript-actually-work-under-the-hood-567f9f17b855
