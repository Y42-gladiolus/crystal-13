// C++: PolyAtom Core Facet
#include <iostream>
#include <string>
struct Atom { std::string id; int duration; };
int main() {
    Atom buildCore = {"build_core", 10};
    std::cout << "=== PolyAtom Core: C++ Facet ===" << std::endl;
    std::cout << "Hello from C++!" << std::endl;
    std::cout << "Atom: " << buildCore.id << " (" << buildCore.duration << "ms)" << std::endl;
    return 0;
}
