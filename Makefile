# Makefile for Gridfinity OpenSCAD Project

# Variables
GRIDFINITY_REPO := https://github.com/jeffbarr/gridfinity-rebuilt-openscad.git
GRIDFINITY_DIR := gridfinity-rebuilt-openscad
OPENSCAD := openscad
BUILD_DIR := build

# Main targets
.PHONY: all clean setup build

all: setup build

# Setup the project structure
setup: $(GRIDFINITY_DIR)

# Download the Gridfinity refined repo if it doesn't exist
$(GRIDFINITY_DIR):
	git clone $(GRIDFINITY_REPO) $(GRIDFINITY_DIR)

# Update the Gridfinity repo
update-gridfinity:
	cd $(GRIDFINITY_DIR) && git pull

# Build target (customize this for your specific models)
build: setup
	mkdir -p $(BUILD_DIR)
	$(OPENSCAD) -o $(BUILD_DIR)/my_model.stl my_model.scad

# Clean the build directory
clean:
	rm -rf $(BUILD_DIR)

# Deep clean (removes the Gridfinity repo too)
clean-all: clean
	rm -rf $(GRIDFINITY_DIR)

# Helper target to list all available make targets
help:
	@echo "Available targets:"
	@echo "  all         - Setup and build the project"
	@echo "  setup       - Download the Gridfinity repository"
	@echo "  update-gridfinity - Update the Gridfinity repository"
	@echo "  build       - Build your OpenSCAD models"
	@echo "  clean       - Remove generated files"
	@echo "  clean-all   - Remove generated files and Gridfinity repository"
	@echo "  help        - Show this help message"