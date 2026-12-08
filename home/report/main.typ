// Отчёт по лабораторной работе №6 по ОАиП (БГУИР, группа 658304,
// вариант 5). Листинги читаются напрямую из ../1/main.c .. ../2/main.c,
// терминальные окна — из реальных запусков (make report).

#import "../../template/oaip.typ": *

#show: oaip.with(
  lab: 6,
  title: "Сортировки",
  group: "658304",
  variant: 5,
  student: "Дерновский А. П.",
  teacher: "Селезнев А. И.",
  city: "Минск",
  year: 2026,
  goal: [Научиться сортировать одномерные и двумерные массивы, в том числе матрицы, изучив метод пузырька и метод Шелла. Лабораторная работа включает в себя 2 задачи для выполнения. Задачи решаются последовательно.],
)

// Листинги длиннее страницы переносятся: figure в Typst неразрывен,
// поэтому листинг — обычный block с отдельным счётчиком и подписью под ним.
#let listing-no = counter("listing")
#let listing(source, caption: none, lang: "c", line-numbers: true, size: 0.62em) = {
  listing-no.step()
  block(
    width: 100%, fill: luma(248), radius: 4pt, inset: 10pt, breakable: true,
    {
      set align(left)
      set text(font: ("DejaVu Sans Mono", "Liberation Mono"), size: size)
      set par(justify: false, leading: 0.62em, spacing: 0.62em, first-line-indent: 0mm)
      set raw(align: left, tab-size: 4)
      show raw.line: it => if line-numbers {
        box(width: 1.9em, align(right, text(fill: luma(120), str(it.number)))) + h(6pt) + it
      } else {
        it
      }
      raw(source, lang: lang)
    },
  )
  v(0.35em)
  align(center, text(size: 0.9em, context [
    Листинг #listing-no.display().first(). #caption
  ]))
}

В обеих задачах память выделяется динамически: количество элементов
или размеры матрицы вводит пользователь, после чего `malloc` выделяет
ровно столько памяти, сколько нужно фактическим данным. Глобальных
массивов и массивов переменной длины нет. Логика каждой задачи вынесена
в отдельные функции; сортировки оформлены как функции типа `void`, которые
работают с массивом через указатель. Общие операции — чтение чисел и проверка выделения
памяти — вынесены в `common.h`: `read_int`, `read_value`, `xmalloc`.
Заполнение вручную или случайными числами выбирается пользователем.
Во второй задаче дополнительные массивы не используются: суммы строк
считаются на лету при сравнении.

#{
  show figure.where(kind: "listing"): set block(breakable: true)
  listing(read("../common.h"), caption: [Общий модуль ввода и выделения памяти], size: 0.62em)
}

#heading(numbering: none, outlined: false)[Задание № 1]

*Описание задания.* В одномерном массиве выполнить сортировку чётных
элементов, расположенных после максимального элемента, методом пузырька.

#{
  show figure.where(kind: "listing"): set block(breakable: true)
  listing(read("../1/main.c"), caption: [Программа к заданию № 1], size: 0.62em)
}

#terminal("/home/report/assets/term.json", n: 1, caption: [Результаты выполнения задания № 1])

#pagebreak()

#heading(numbering: none, outlined: false)[Задание № 2]

*Описание задания.* В матрице размером $N times M$ выполнить сортировку
строк по возрастанию суммы положительных элементов методом Шелла.
Дополнительные массивы не использовать.

Во втором запуске суммы строк 5 и 0, поэтому строка из отрицательных
чисел становится первой.

#{
  show figure.where(kind: "listing"): set block(breakable: true)
  listing(read("../2/main.c"), caption: [Программа к заданию № 2], size: 0.62em)
}

#terminal("/home/report/assets/term.json", n: 2, caption: [Результаты выполнения задания № 2])
