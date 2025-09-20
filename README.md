# Portable Python
This project helps you create a portable Python environment, based on an official embeddable distribution. The environment behaves like a virtual environment (venv), but does not require installation.

**Currently only for Windows!**

## Instructions
1. Download an embeddable zip from [The official Python website](https://www.python.org/downloads/windows/) (e.g., Windows embeddable package 64-bit).
2. Run the build script
    ```bat
    ./build_portable_python.bat <embeddable-python.zip> <output-name>
    ```
    For example:
    ```bat
    .\build_portable_python.bat .\python-3.12.10-embed-amd64.zip my_python-3.12
    ```

3. Copy and unpack the finalized ZIP file to wherever you want to use it. 
4. Use it like a Python environment created with *venv*:
    ```bat
    ./<output-name>/Scripts/activate
    ```
    You can deactivate it with
    ```bat
    deactivate
    ```
    It also works in VsCode if you have installed the Python extension (Ctrl+Shift+P > Python: Select Interpreter).
5. If activated, you can check if the correct Python installation is used with
    ```bat
    python -c "import sys; print(sys.executable)"
    ```