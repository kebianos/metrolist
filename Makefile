.PHONY: build clean build-clean install simualted

build:
	mkdir -p build
	cp -r debian usr opt build/
	cd build && debuild -us -uc -b

clean:
	rm -rf build *.build* *.changes *.deb

build-clean:
	rm -rf build *.build* *.changes *.deb
	mkdir -p build
	cp -r debian opt usr build/
	cd build && debuild -us -uc -b

install:
	make build
	sudo apt install ./kebianos*.deb -y

simulated: 
	make build
	apt install -s ./*.deb
