# Caminhos base – ajuste se necessário
QT_VERSION       ?= 6.10.0
QT_BASE          ?= $(HOME)/Qt

.PHONY: build clean

all: prepare build

########################################
# Host: gcc_64
########################################
prepare:
	PKG_CONFIG_PATH=/usr/lib/x86_64-linux-gnu/pkgconfig \
	cmake \
		-S . \
		-B build\
		-DCMAKE_PREFIX_PATH=$(QT_BASE)/$(QT_VERSION)/gcc_64

## run: Executa o binário compilado para Linux
run:
	@echo "▶️  Executando aplicação..."
	build/`sed -n 's/.*qt_add_executable(\([^[:space:]]*\).*/\1/p' CMakeLists.txt`

## compile: Compila o projeto já configurado (usa build/ existente)
build:
	@echo "🔨 Compilando..."
	cmake --build build

########################################
# Limpeza
########################################
clean:
	@echo "🧹 Limpando build..."
	rm -rf build
