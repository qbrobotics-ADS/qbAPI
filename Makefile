CXX ?= g++
AR ?= ar
CXXFLAGS ?= -O2

ifeq ($(OS),Windows_NT)
OBJ_DIR := objs_win
LIB_DIR := lib_win
MKDIR = if not exist "$(subst /,\,$@)" mkdir "$(subst /,\,$@)"
else
OBJ_DIR := objs_unix
LIB_DIR := lib_unix
MKDIR = mkdir -p "$@"
endif

OBJECTS := $(OBJ_DIR)/qbmove_communications.o $(OBJ_DIR)/cp_communications.o
LIBRARY := $(LIB_DIR)/libqbmove_comm.a

.PHONY: all
.DELETE_ON_ERROR:
all: $(LIBRARY)

$(OBJ_DIR) $(LIB_DIR):
	$(MKDIR)

$(OBJ_DIR)/%.o: src/%.cpp | $(OBJ_DIR)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) -MMD -MP -c $< -o $@

$(LIBRARY): $(OBJECTS) | $(LIB_DIR)
	$(AR) rcs $@ $^

-include $(OBJECTS:.o=.d)
