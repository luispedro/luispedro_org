---
title: Jug
meta: Jug is a task-based parallelization framework for Python. Write your computation as tasks and run it across multiple processes or cluster nodes
---

A dedicated page with documentation is available at
[https://jug.rtfd.org](https://jug.rtfd.org). This page is just a summary.

# Jug: A Task-Based Parallelization Framework

## Citation

If you use Jug to generate results for a scientific publication, please
cite:

> Coelho, L.P., (2017). Jug: Software for Parallel Reproducible
> Computation in Python. Journal of Open Research Software. 5(1), p.30.
>
> <https://doi.org/10.5334/jors.161>

## What is it?

It is a *light-weight, Python only, distributed computing framework.*

Jug allows you to write code that is broken up into tasks and run
different tasks on different processors. You can also think of it as a
lightweight map-reduce type of system, although it\'s a bit more
flexible (and less scalable).

It has two storage backends: One uses the filesystem to communicate
between processes and works correctly over NFS, so you can coordinate
processes on different machines. The other uses a redis database and all
it needs is for different processes to be able to communicate with a
common redis server.

Jug is a pure Python implementation and should work on any platform.
Python 3 is supported (at least 3.3 and greater).

[Jug Documentation and Tutorial](https://jug.rtfd.org)

## Short Example

Here is a one minute example. Save the following to a file called
`primes.py` (if you have installed jug, you can also obtain this example
by running `jug demo` on the command line):

    from jug import TaskGenerator

    @TaskGenerator
    def is_prime(n):
        from time import sleep

        # Sleep for 1 second, this runs too fast and is not a good demo
        sleep(1.)
        for j in range(2, n - 1):
            if (n % j) == 0:
                return False
        return True

    @TaskGenerator
    def count_primes(ps):
        return sum(ps)

    @TaskGenerator
    def write_output(n):
        with open('output.txt', 'wt') as output:
            output.write(f"Found {n} primes <= 100.\n")

    primes100 = []
    for n in range(2, 101):
        primes100.append(is_prime(n))

    n_primes = count_primes(primes100)
    write_output(n_primes)

This is a brute-force way to find all the prime numbers up to 100. Of
course, this is only for didactic purposes, normally you would use a
better method. Similarly, the `sleep` function is so that it does not
run too fast. Still, it illustrates the basic functionality of Jug for
embarrassingly parallel problems.

Type `jug status primes.py` to get:

          Failed     Waiting       Ready    Complete      Active  Task name
    -------------------------------------------------------------------------------------
               0           1           0           0           0  primes.count_primes
               0           0          99           0           0  primes.is_prime
               0           1           0           0           0  primes.write_output
    .....................................................................................
               0           2          99           0           0  Total

This tells you that you have 99 tasks called `primes.is_prime` ready to
run, while both other tasks are *waiting* (i.e., they need the
`primes.is_prime` tasks to finish). So run `jug execute primes.py &`.
You can even run multiple instances in the background (if you have
multiple cores, for example). After starting 4 instances and waiting a
few seconds, you can check the status again (with `jug status primes.py`):

          Failed     Waiting       Ready    Complete      Active  Task name
    -------------------------------------------------------------------------------------
               0           1           0           0           0  primes.count_primes
               0           0          63          32           4  primes.is_prime
               0           1           0           0           0  primes.write_output
    .....................................................................................
               0           2          63          32           4  Total

Now you have 32 tasks complete, 4 active (running), and 63 still ready.
Eventually, they will all finish (including `count_primes` and
`write_output`, which writes `Found 25 primes <= 100.` to `output.txt`)
and you can inspect the results with `jug shell primes.py`. This
requires `ipython` to be installed and will give you an `ipython` shell.
The `primes100` variable is available, but it is an ugly list of
`jug.Task` objects. To get the actual value, you call the `value`
function:

    In [1]: primes100 = value(primes100)

    In [2]: primes100[:10]
    Out[2]: [True, True, False, True, False, True, False, False, False, True]

## More Information

Here are the [full API docs](https://jug.readthedocs.io/en/latest/),
which include several worked-out examples:
[decrypting a password](https://jug.readthedocs.io/en/latest/decrypt-example.html),
[processing text](https://jug.readthedocs.io/en/latest/text-example.html),
and [segmenting images](https://jug.readthedocs.io/en/latest/segmentation-example.html).
There is also a *video* ([vimeo](https://vimeo.com/8972696)) and a
[presentation](/files/jug-decrypt-presentation.pdf).

*Mailing List*: <https://groups.google.com/g/jug-users>

## Where can I get this?

[PyPI](https://pypi.python.org/pypi/Jug) for stable releases,
[github](https://github.com/luispedro/jug) for the cutting edge. The code
is licensed MIT.

You should be able to use `pip`:

    pip install jug

## Features

-   Persistent data across runs
-   Re-use partial results if you change the algorithms (for example, if
    you search over a few more parameters for the best, then it will
    reuse the pre-computed values). Normally, I have a main computation
    script and then write a second visualisation script to plot out the
    results or compute some summary statistics and it\'s good if the
    second script is easy to write, easy to change, and reuses all
    computational results seamlessly.
-   Supports concurrency with a very flexible system: CPUs can join the
    computation at any time. This allows it to be used in batch
    processing systems.
-   You can check up on the status of the computation at any time (`jug status`)
-   Two backends: file-based if all the processors share a filesystem
    (works over NFS too) or [redis](https://redis.io/)
    based if they can all connect to the same redis server.
