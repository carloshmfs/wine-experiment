CXX := x86_64-w64-mingw32-g++

main_target := program.exe
dll_target := KERNEL32.dll

main_target_srcs := winApp.cpp
dll_target_srcs := dllProxy.cpp

main_target_objects := $(addsuffix .obj, $(basename $(main_target_srcs)))
dll_target_objects := $(addsuffix .obj, $(basename $(dll_target_srcs)))


.PHONY: all $(main_target) $(dll_target)
all: $(main_target) $(dll_target)

$(main_target): $(main_target_objects)
	$(CXX) -static $^ -o $(main_target)

$(main_target_objects): %.obj: %.cpp
	$(CXX) -c $< -o $@

$(dll_target): $(main_target_objects)
	$(CXX) -static $^ -o $(dll_target)

$(dll_target_objects): %.obj: %.cpp
	$(CXX) -c $< -o $@

clean:
	rm -rf $(main_target_objects) $(dll_target_objects) $(main_target) $(dll_target)
