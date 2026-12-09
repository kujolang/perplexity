# Stream metadata performance

The Perplexity driver checks for the four supported search metadata fields directly on each validated response event. It copies only array values, preserving citations from earlier frames and replacing them when later frames supply arrays.

Four alternating samples decoded 5,002 synthetic Sonar SSE frames on Kujo 1.10.0 and Intel macOS. Against baseline ba0a228796bf7fada0ec5c4a799caa72eff9e61f, the median fell from 1,275.03 ms to 1,009.13 ms, a 20.9% reduction. All eight complete results had the same SHA-256 after normalization of the generated timestamp. This fixture measures parsing and normalization without network requests.

The native client and driver suites passed, including the test that retains citations from an earlier event and search results from the terminal event.
