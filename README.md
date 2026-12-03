# Лабораторные работы по САПР

Автор: Томбулов М.Ю. (frolovky). Группа: М3О-410Б-23.
Вариант: 20. Для перекрёстка в ЛР 3 выбран вариант 2.
Плата: Terasic DE1, Cyclone II EP2C20F484C7. Quartus II 13.0.

## Содержимое

| Работа | Каталог | Состояние |
|---|---|---|
| 1 | lab1 | Исходники, SDC, area/timing, прошивка; заполненный отчёт с фото |
| 2 | lab2 | APB: два режима, 17 проверенных передач, заполненный отчёт; тег lab2-v20-final |
| 3 | lab3 | Nios II, перекрёсток 2, модель PASS, прошивка DE1 и заполненный отчёт с фото; тег lab3-v20-final |
| 4 | lab4 | Nios II + APB, 16 байтов PASS, прошивка DE1 и заполненный отчёт с фото; тег lab4-v20-final |

Отчёты находятся в reports. Не включаются db, incremental_db, временные файлы и рабочие библиотеки моделирования.

## Быстрая проверка

Запустите `python verify_lab1.py`. Скрипт читает таблицы case из реальных исходников Reg1L.v и rsp.v и проверяет десять состояний варианта.

Сборка и запуск на плате описаны в lab1/README.md. Открывать проект следует из lab1.

## Обновление develop

Добавлен режим `python verify_lab1.py --all-inputs`: проверка всех 1024 комбинаций переключателей по исходным таблицам Verilog. Проверка Python дополняет функциональное и post-fit моделирование, но не заменяет проверку аппаратных задержек.

## Проверка и слияние

В ветке test выполнено `python verify_lab1.py --all-inputs`: PASS для всех 1024 комбинаций. Изменения develop объединены с test; проверенный результат возвращён в main. Ветки сохранены для просмотра истории задания.

### История перед добавлением отчёта

```text
*   4d4c4d7 (HEAD -> main) Merge tested changes back into original main branch
|\  
| * 805368b (test) Record successful source verification on test
| * 2c0a0e6 Merge develop into test for verification
|/| 
| * 3d62050 (develop) Add full 1024-input verification on develop
* | 81478ff Document submission rules on original main branch
|/  
* a4146a7 Organize four labs and add executable source verification
* 63a902d Add verified DE1 FPGA programming file
* 2bb02cc Add area and timing reports from successful compilation
* d95ca45 Add virtual clock and I/O timing constraints
* b97f87c Add lab 1 variant 20 source code and DE1 project
```

## Отчёты для сдачи

- [ЛР 1](reports/Томбулов_МЮ_М3О_410Б_23_САПР_ЛР_1.docx)
- [ЛР 2](reports/Томбулов_МЮ_М3О_410Б_23_САПР_ЛР_2.docx)
- [ЛР 3](reports/Томбулов_МЮ_М3О_410Б_23_САПР_ЛР_3.docx)
- [ЛР 4](reports/Томбулов_МЮ_М3О_410Б_23_САПР_ЛР_4.docx)
