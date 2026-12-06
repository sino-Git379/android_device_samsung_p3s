# device_samsung_p3s (черновик)

Дерево Galaxy S21 Ultra Exynos (SM-G998B) под LineageOS 23.2 / crDroid 12 (ветка 16.0).
Сделано из дерева S21 (o1s) от [exy2100](https://github.com/exy2100/android_device_samsung_o1s),
отличия Ultra взяты из старого [p3s lineage-21](https://github.com/Exynos2100-common/android_device_samsung_p3s).
Ни разу не собиралось, это стартовая точка.

## Что уже поменяно под Ultra
- имена o1s -> p3s, модель SM-G998B, плотность 560, бутанимация 1440
- modules.load: панель s6e3had, камеры hm3/hm1/gh1 + лазерный AF, S Pen (w9020), вибра cs40l2x, UWB, датчик sx9360
- прошивки в vendor_boot/recovery: тач y792_p3, S Pen w9020, лазер vl53l5
- камеры: доп. ID 50 и 52 (два телевика)
- отпечаток, кнопка питания, батарея 5000 мАч, power_profile, имя устройства
- proprietary-files: Wi-Fi/BT BCM4389 вместо BCM4375, прошивки S Pen, лазера, вибры

## Что осталось (grep TODO(p3s))
1. Версия прошивки G998B в lineage_p3s.mk и proprietary-files.txt
2. Блобы: распаковать стоковую G998B и прогнать extract-files.py, получится vendor/samsung/p3s
3. Проверить каждый путь в proprietary-files.txt по стоковому vendor
4. displayconfig: id панели Ultra и файл со стока
5. mixer_paths.xml и sensors/hals.conf со стока G998B
6. Яркость в overlay core config.xml и высота статусбара
7. Wi-Fi BCM4389: проверить, что common-дерево и ядро грузят прошивку из нужной папки
