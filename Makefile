# Compiler and flags
CC = dotnet

# Project name
PROJ = DotLox
EXE	 = dotlox

# Output directories
BIN_DIR = bin
OBJ_DIR = obj

# Output binary
DBG = $(BIN_DIR)/Debug/net10.0/$(EXE)
REL = $(BIN_DIR)/Release/net10.0/$(EXE)

.PHONY: debug release script install test clean ifdef else endif

# Targets
debug: $(DBG)
release: $(REL)

# Build with dotnet
$(DBG):
	$(CC) build $(PROJ).csproj
$(REL):
	$(CC) build $(PROJ).csproj --configuration Release

# Run code generation script
script:
	python tool/generate_ast.py src/

ifndef $(DESTDIR)
DESTDIR = /usr/local/bin
endif

# Install to /usr/bin
install: $(REL)
	@if [ -f $(DESTDIR)/$(EXE) ]; then 			\
		rm $(DESTDIR)/$(EXE) 					\
		   $(DESTDIR)/$(EXE).deps.json			\
		   $(DESTDIR)/$(EXE).dll				\
		   $(DESTDIR)/$(EXE).runtimeconfig.json;\
	fi
	@if [ -f $(REL) ]; then			 			\
		mv $(REL)* $(DESTDIR); 		 			\
	fi

# Run tests
test:
	@if [ -f $(REL) ]; then		\
		./$(REL);				\
	elif [ -f $(DBG) ]; then	\
		./$(DBG);				\
	fi

# Clean build artifacts via CLI parameter
clean:
	rm -rf $(OBJ_DIR) $(BIN_DIR)
