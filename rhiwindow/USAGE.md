
# local Qt 6.10.0 -- instalacao oficial

```{bash}
 make -f main.mak
 make -f main.mak run
 make -f main.mak clean
 make -f main.mak prepare
 make -f main.mak build
```



# local -- instalacao aqt

```{bash}
cd ${HOME}/.config/env/qt
aqt install-qt linux desktop 6.10.0 gcc_64
```


```{bash}
make QT_VERSION=6.10.0 QT_BASE=${HOME}/.config/env/qt -f main.mak
make QT_VERSION=6.10.0 QT_BASE=${HOME}/.config/env/qt -f main.mak run
make QT_VERSION=6.10.0 QT_BASE=${HOME}/.config/env/qt -f main.mak clean
make QT_VERSION=6.10.0 QT_BASE=${HOME}/.config/env/qt -f main.mak prepare
make QT_VERSION=6.10.0 QT_BASE=${HOME}/.config/env/qt -f main.mak build
```


