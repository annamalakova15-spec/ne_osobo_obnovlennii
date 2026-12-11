# import tkinter as tk
# from tkinter import ttk, messagebox
# import psycopg2
# from PIL import Image, ImageTk
#
#
# # главное окно
#
# root = tk.Tk()
# root.title("Flowers House")
# root.geometry("500x410")
#
# #фон
# fon = "C:/Users/user/Desktop/PythonProject26/foni.jpg"
# original_image = Image.open(fon)
# bg_label = tk.Label(root)
# bg_label.place(x=0, y=0, relwidth=1, relheight=1)
#
# #расширяет картинку по размеру окна
# def update_bg(event=None):
#     w, h = root.winfo_width(), root.winfo_height()
#     img = ImageTk.PhotoImage(original_image.resize((w, h), Image.LANCZOS))
#
#     bg_label.config(image=img)
#     bg_label.image = img
#
# root.bind("<Configure>", update_bg)
#
# #иконка
# icon = tk.PhotoImage(file="C:/Users/user/Desktop/pinc.png")
# root.iconphoto(True, icon)
#
# #название
# tk.Label(
#     root,
#     text="'Fl🌸wers H🌸use'",
#     font=("Lucida Handwriting", 24),
#     fg="rosybrown",
#     bg="white").pack(pady=80)
#
# # Подключение к БД
# connection = None #если успешно, то активно, если нет, то None, и программа не падает
# try:
#     connection = psycopg2.connect(
#         host="localhost",
#         port="5432",
#         database="Flowers_marcet",
#         user="postgres",
#         password="110299")
#     print("Подключение установлено")
# except Exception as e:
#     print(f"Ошибка БД: {e}")
#
# #запись данных
# cart = []
# current_client_id = None #пользователь под именем гостя пока не зайдет не сможет заказать ничего
#
#
# def catalog(tree):
#     for r in tree.get_children(): tree.delete(r)
#     if not connection: return
#     try:
#         cur = connection.cursor()
#         cur.execute("""
#         SELECT
#         Товар.Название,
#         Товар.Цвет,
#         Товар.Размер,
#         Склад.Цена,
#         Склад."Кол-во штук"
#         FROM Склад
#         JOIN Товар
#         ON Склад.Товар = Товар.id""")
#         for r in cur.fetchall(): tree.insert("", "end", values=r)
#         cur.close()
#     except Exception as error:
#         print(f"Ошибка загрузки данных {error}")
#
# def dannie(tree, cid):
#     for r in tree.get_children(): tree.delete(r)
#     if not connection or not cid: return
#     try:
#         cur = connection.cursor()
#         cur.execute("""
#         SELECT
#         Заказы.id,
#         Товар.Название,
#         Товар.Цвет,
#         Заказы.Цена,
#         Заказы.Время,
#         Заказы."Статус"
#         FROM Заказы
#         JOIN Склад ON Заказы.Покупка = Склад.id
#         JOIN Товар ON Склад.Товар = Товар.id
#         WHERE Заказы."Клиент" = %s
#         ORDER BY Заказы.id DESC""", (cid,))
#
#         for r in cur.fetchall():
#             s = r[5]
#             tag = 'completed' if s == 'Выполнен' else ('cancelled' if s == 'Отменен' else 'active')
#             tree.insert("", "end", values=r, tags=(tag,))
#         tree.tag_configure('active', background='#FFFFFF', foreground='#4A3F35')
#         tree.tag_configure('completed', background='#E8F5E9', foreground='#2E7D32')
#         tree.tag_configure('cancelled', background='#FFEBEE', foreground='#C62828')
#         cur.close()
#     except Exception as error:
#         print(f"Ошибка загрузки данных {error}")
#
# # корзина покупок
#
# def corzina():
#     sel = catalog_tree.selection()
#     if not sel:
#         messagebox.showwarning("Внимание", "Выберите букет!")
#         return
#     vals = catalog_tree.item(sel[0])['values']
#     #сомнительный код
#     cart.append({'name': vals[0], 'color': vals[1], 'size': vals[2], 'price': float(vals[3])})
#
#     update_cart()
#     messagebox.showinfo("Успех", f"'{vals[0]}' добавлен в корзину!")
# # удалить из корзины
# def remove():
#     sel = cart_tree.selection()
#     if not sel: return
#     cart.pop(cart_tree.index(sel[0]))
#     update_cart()
# #обновить корзину
# def update_cart():
#     for r in cart_tree.get_children(): cart_tree.delete(r)
#     total = 0
#     for item in cart:
#         cart_tree.insert("", "end", values=(item['name'], item['color'], item['size'], item['price'], 1))
#         total += item['price']
#     total_label.config(text=f"Итого: {total:.2f} ₽")
# #оформить заказ
# def checkout():
#     if not cart:
#         messagebox.showwarning("Внимание", "Корзина пуста!")
#         return
#     if not current_client_id:
#         messagebox.showwarning("Внимание", "Сначала войдите в личный кабинет!")
#         return
#     try:
#         cur = connection.cursor()
#         for item in cart:
#             cur.execute("""
#             SELECT
#             Склад.id
#             FROM Склад
#             JOIN Товар
#             ON Склад.Товар = Товар.id
#             WHERE Товар.Название = %s""",
#             (item['name'],))
#             sid = cur.fetchone()[0]
#             cur.execute("""
#             INSERT INTO
#             "Заказы"
#             ("Клиент", "Покупка", "Цена", "Статус")
#             VALUES (%s, %s, %s, 'Активен')""",
#             (current_client_id, sid, item['price']))
#         connection.commit()
#         cur.close()
#         cart.clear()
#         update_cart()
#         messagebox.showinfo("Успех", "Заказ оформлен!")
#         dannie(orders_tree, current_client_id)
#     except Exception as error :
#         messagebox.showerror("Ошибка", str(error))
#
#
# #  КЛИЕНТСКОЕ ОКНО
# def open_client_window():
#     root.withdraw()
#     new = tk.Toplevel(root)
#     new.title("Flowers House - Клиент")
#     new.geometry("650x600")
#     new.protocol("WM_DELETE_WINDOW", lambda: back_to_menu(new))
#
#     # Фон клиентского окна
#     client_bg_label = tk.Label(new)
#     client_bg_label.place(x=0, y=0, relwidth=1, relheight=1)
#
#     def update_client_bg(event=None):
#         w, h = new.winfo_width(), new.winfo_height()
#         img = ImageTk.PhotoImage(original_image.resize((w, h), Image.LANCZOS))
#         client_bg_label.config(image=img)
#         client_bg_label.image = img
#
#     new.bind("<Configure>", update_client_bg)
#
#     # Заголовок клиентского окна
#     tk.Label(new, text="'Fl🌸wers H🌸use'", font=("Lucida Handwriting", 24),
#              fg="rosybrown", bg="white").pack(pady=15)
#
#     # Вкладки
#     notebook = ttk.Notebook(new)
#     notebook.pack(expand=True, fill="both", padx=10, pady=5)
#
#     # Каталог
#     cat_frame = ttk.Frame(notebook)
#     notebook.add(cat_frame, text="🌸 Каталог")
#     global catalog_tree
#
#     catalog_tree = ttk.Treeview(cat_frame, columns=("Название", "Цвет", "Размер", "Цена", "Остаток"), show='headings')
#     for col in ("Название", "Цвет", "Размер", "Цена", "Остаток"):
#         catalog_tree.heading(col, text=col)
#         catalog_tree.column(col, width=110, anchor='center')
#     catalog_tree.pack(fill='both', expand=True, padx=10, pady=10)
#     tk.Button(cat_frame, text="➕ В корзину", command=corzina,
#               bg="#FF69B4", fg="white", relief="flat").pack(pady=5)
#     catalog(catalog_tree)
#
#     # Корзина
#     cart_frame = ttk.Frame(notebook)
#     notebook.add(cart_frame, text="🛒 Корзина")
#     global cart_tree, total_label
#     cart_tree = ttk.Treeview(cart_frame, columns=("Название", "Цвет", "Размер", "Цена", "Кол-во"), show='headings')
#     for col in ("Название", "Цвет", "Размер", "Цена", "Кол-во"):
#         cart_tree.heading(col, text=col)
#         cart_tree.column(col, width=110, anchor='center')
#     cart_tree.pack(fill='both', expand=True, padx=10, pady=10)
#     total_label = tk.Label(cart_frame, text="Итого: 0.00 ₽", font=("Segoe UI", 12, "bold"), fg="#BC8F8F")
#     total_label.pack(pady=5)
#     tk.Button(cart_frame, text="🗑️ Удалить", command=remove,
#               bg="#FF69B4", fg="white", relief="flat").pack(pady=3)
#     tk.Button(cart_frame, text=" Оформить", command=checkout,
#               bg="#4CAF50", fg="white", relief="flat").pack(pady=5)
#
#     # Мои заказы
#     ord_frame = ttk.Frame(notebook)
#     notebook.add(ord_frame, text=" Мои заказы")
#     global orders_tree
#     orders_tree = ttk.Treeview(ord_frame, columns=("ID", "Товар", "Цвет", "Цена", "Время", "Статус"), show='headings')
#     for col in ("ID", "Товар", "Цвет", "Цена", "Время", "Статус"):
#         orders_tree.heading(col, text=col)
#         orders_tree.column(col, width=90, anchor='center')
#     orders_tree.pack(fill='both', expand=True, padx=10, pady=10)
#     tk.Button(ord_frame, text=" Обновить",
#               command=lambda: dannie(orders_tree, current_client_id),
#               bg="#FF69B4", fg="white", relief="flat").pack(pady=5)
#
#     # Личный кабинет
#     prof_frame = ttk.Frame(notebook)
#     notebook.add(prof_frame, text="👤 Кабинет")
#     # tk.Label(prof_frame, text="Раздел в разработке", font=("Segoe UI", 14),
#     #          fg="#BC8F8F", bg="#FFF0F5").pack(pady=40)
#
#     # Стили
#     style = ttk.Style()
#     style.theme_use('clam')
#     style.configure('TNotebook', bg="#FFF0F5", borderwidth=0)
#     style.configure('TNotebook.Tab', font=('Times New Roman', 10, 'bold'),
#                     background='#F5E6E0', foreground="#4A3F35", padding=[10, 4])
#     style.map('TNotebook.Tab', background=[('selected', '#BC8F8F')], foreground=[('selected', 'white')])
#     style.configure('Treeview.Heading', relief='flat', background="#BC8F8F", foreground='white',
#                     font=('Segoe UI', 10, 'bold'), padding=[8, 4])
#     style.configure('Treeview', background="#FFFFFF", foreground="#4A3F35", rowheight=28,
#                     font=('Segoe UI', 9), relief='flat', borderwidth=1)
#
# def back_to_menu(new):
#     new.destroy()
#     root.deiconify()
#
#
# #КНОПКА
#
# btn = tk.Button(root, text="Перейти в магазин", command=open_client_window,
#                 fg="#DEB887", font=("Segoe UI", 9, "bold"))
#
# def on_enter(event):
#     btn.config(font=("Segoe UI", 11, "bold"), padx=12, pady=12)
#
# def on_leave(event):
#     btn.config(font=("Segoe UI", 9, "bold"), padx=10, pady=10)
#
# btn.bind("<Enter>", on_enter)
# btn.bind("<Leave>", on_leave)
# btn.pack(pady=60)
#
# update_bg()
# root.mainloop()


import tkinter as tk
from tkinter import ttk, messagebox
import psycopg2
from PIL import Image, ImageTk

# ==========================================
# ГЛАВНОЕ ОКНО
# ==========================================
root = tk.Tk()
root.title("Flowers House")
root.geometry("500x410")

fon = "C:/Users/user/Desktop/PythonProject26/foni.jpg"
original_image = Image.open(fon)
bg_label = tk.Label(root)
bg_label.place(x=0, y=0, relwidth=1, relheight=1)


def update_bg(event=None):
    w, h = root.winfo_width(), root.winfo_height()
    img = ImageTk.PhotoImage(original_image.resize((w, h), Image.LANCZOS))
    bg_label.config(image=img)
    bg_label.image = img


root.bind("<Configure>", update_bg)

try:
    icon = tk.PhotoImage(file="C:/Users/user/Desktop/pinc.png")
    root.iconphoto(True, icon)
except:
    pass

tk.Label(root, text="'Fl🌸wers H🌸use'", font=("Lucida Handwriting", 24),
         fg="rosybrown", bg="white").pack(pady=80)

# Подключение к БД
connection = None
try:
    connection = psycopg2.connect(host="localhost", port="5432",
                                  database="Flowers_marcet", user="postgres", password="110299")
    print("Подключение установлено")
except Exception as e:
    print(f"Ошибка БД: {e}")

cart = []
current_client_id = None
current_client_fio = None

# Глобальные виджеты кабинета (будут созданы в open_client_window)
phone_entry = None
password_entry = None
login_btn = None
reg_btn = None
fio_label = None
catalog_tree = None
cart_tree = None
orders_tree = None
total_label = None


# ==========================================
# ФУНКЦИИ БД
# ==========================================
def catalog(tree):
    for r in tree.get_children(): tree.delete(r)
    if not connection: return
    try:
        cur = connection.cursor()
        cur.execute("""SELECT Товар.Название, Товар.Цвет, Товар.Размер,
            Склад.Цена, Склад."Кол-во штук" FROM Склад
            JOIN Товар ON Склад.Товар = Товар.id""")
        for r in cur.fetchall(): tree.insert("", "end", values=r)
        cur.close()
    except Exception as error:
        print(f"Ошибка загрузки данных {error}")


def dannie(tree, cid):
    for r in tree.get_children(): tree.delete(r)
    if not connection or not cid: return
    try:
        cur = connection.cursor()
        cur.execute("""SELECT Заказы.id, Товар.Название, Товар.Цвет,
            Заказы.Цена, Заказы.Время, Заказы."Статус", Заказы."Способ оплаты"
            FROM Заказы
            JOIN Склад ON Заказы.Покупка = Склад.id
            JOIN Товар ON Склад.Товар = Товар.id
            WHERE Заказы."Клиент" = %s
            ORDER BY Заказы.id DESC""", (cid,))
        for r in cur.fetchall():
            s = r[5]
            tag = 'completed' if s == 'Выполнен' else ('cancelled' if s == 'Отменен' else 'active')
            tree.insert("", "end", values=r, tags=(tag,))
        tree.tag_configure('active', background='#FFFFFF', foreground='#4A3F35')
        tree.tag_configure('completed', background='#E8F5E9', foreground='#2E7D32')
        tree.tag_configure('cancelled', background='#FFEBEE', foreground='#C62828')
        cur.close()
    except Exception as error:
        print(f"Ошибка загрузки данных {error}")


# ==========================================
# КОРЗИНА
# ==========================================
def corzina():
    sel = catalog_tree.selection()
    if not sel:
        messagebox.showwarning("Внимание", "Выберите букет!")
        return
    vals = catalog_tree.item(sel[0])['values']
    cart.append({'name': vals[0], 'color': vals[1], 'size': vals[2], 'price': float(vals[3])})
    update_cart()
    messagebox.showinfo("Успех", f"'{vals[0]}' добавлен в корзину!")


def remove_from_cart():
    sel = cart_tree.selection()
    if not sel: return
    cart.pop(cart_tree.index(sel[0]))
    update_cart()


def update_cart():
    for r in cart_tree.get_children(): cart_tree.delete(r)
    total = 0
    for item in cart:
        cart_tree.insert("", "end", values=(item['name'], item['color'], item['size'], item['price'], 1))
        total += item['price']
    total_label.config(text=f"Итого: {total:.2f} ₽")


# ==========================================
# ВЫБОР ОПЛАТЫ
# ==========================================
def choose_payment():
    if not cart:
        messagebox.showwarning("Внимание", "Корзина пуста!")
        return
    if not current_client_id:
        messagebox.showwarning("Внимание", "Сначала войдите в личный кабинет!")
        return

    pay_win = tk.Toplevel(root)
    pay_win.title("Способ оплаты")
    pay_win.geometry("350x250")
    pay_win.configure(bg="#FFF0F5")
    pay_win.grab_set()

    tk.Label(pay_win, text="Выберите способ оплаты:", font=("Segoe UI", 12, "bold"),
             bg="#FFF0F5", fg="#BC8F8F").pack(pady=15)

    payment_var = tk.StringVar(value="Наличные")

    tk.Radiobutton(pay_win, text="💵 Наличные", variable=payment_var, value="Наличные",
                   bg="#FFF0F5", selectcolor="#BC8F8F", font=("Segoe UI", 11)).pack(anchor='w', padx=50, pady=5)
    tk.Radiobutton(pay_win, text="💳 Карта", variable=payment_var, value="Карта",
                   bg="#FFF0F5", selectcolor="#BC8F8F", font=("Segoe UI", 11)).pack(anchor='w', padx=50, pady=5)

    def confirm_payment():
        pay_method = payment_var.get()
        pay_win.destroy()
        checkout(pay_method)

    tk.Button(pay_win, text="Подтвердить", command=confirm_payment,
              bg="#FF69B4", fg="white", font=("Segoe UI", 11, "bold"), relief="flat",
              padx=30, pady=8).pack(pady=20)


def checkout(payment_method="Наличные"):
    if not cart:
        messagebox.showwarning("Внимание", "Корзина пуста!")
        return
    if not current_client_id:
        messagebox.showwarning("Внимание", "Сначала войдите в личный кабинет!")
        return
    try:
        cur = connection.cursor()
        for item in cart:
            cur.execute("""SELECT Склад.id FROM Склад JOIN Товар ON Склад.Товар = Товар.id
                WHERE Товар.Название = %s""", (item['name'],))
            sid = cur.fetchone()[0]
            cur.execute("""INSERT INTO "Заказы" ("Клиент", "Покупка", "Цена", "Статус", "Способ оплаты")
                VALUES (%s, %s, %s, 'Активен', %s)""",
                        (current_client_id, sid, item['price'], payment_method))
        connection.commit()
        cur.close()
        cart.clear()
        update_cart()
        messagebox.showinfo("Успех", f"Заказ оформлен! Оплата: {payment_method}")
        dannie(orders_tree, current_client_id)
    except Exception as e:
        connection.rollback()
        messagebox.showerror("Ошибка", str(e))


# ==========================================
# ЛИЧНЫЙ КАБИНЕТ
# ==========================================
def login_client():
    global current_client_id, current_client_fio

    phone = phone_entry.get().strip()
    password = password_entry.get().strip()

    if not phone or not password:
        messagebox.showwarning("Внимание", "Введите телефон и пароль!")
        return

    try:
        cur = connection.cursor()
        cur.execute('SELECT id, "Фио" FROM "Клиенты" WHERE "Телефон" = %s AND "Пароль" = %s',
                    (phone, password))
        row = cur.fetchone()
        cur.close()

        if row:
            current_client_id = row[0]
            current_client_fio = row[1]

            fio_label.config(text=f"👤 {row[1]}")
            phone_entry.config(state='disabled')
            password_entry.config(state='disabled')
            login_btn.config(text="Выйти", command=logout_client)
            reg_btn.config(state='disabled')

            messagebox.showinfo("Успех", f"Добро пожаловать, {row[1]}!")
            dannie(orders_tree, current_client_id)
        else:
            messagebox.showerror("Ошибка", "Неверный телефон или пароль!")
    except Exception as e:
        connection.rollback()
        messagebox.showerror("Ошибка БД", str(e))


def register_client():
    reg_win = tk.Toplevel(root)
    reg_win.title("Регистрация")
    reg_win.geometry("350x300")
    reg_win.configure(bg="#FFF0F5")
    reg_win.grab_set()

    tk.Label(reg_win, text="Новый клиент", font=("Segoe UI", 14, "bold"),
             bg="#FFF0F5", fg="#BC8F8F").pack(pady=10)

    tk.Label(reg_win, text="ФИО:", bg="#FFF0F5").pack(pady=3)
    r_fio = tk.Entry(reg_win, width=30)
    r_fio.pack(pady=3)

    tk.Label(reg_win, text="Телефон:", bg="#FFF0F5").pack(pady=3)
    r_phone = tk.Entry(reg_win, width=30)
    r_phone.pack(pady=3)

    tk.Label(reg_win, text="Пароль:", bg="#FFF0F5").pack(pady=3)
    r_pass = tk.Entry(reg_win, width=30, show="*")
    r_pass.pack(pady=3)

    def save_reg():
        fio = r_fio.get().strip()
        phone = r_phone.get().strip()
        password = r_pass.get().strip()

        if not fio or not phone or not password:
            messagebox.showwarning("Внимание", "Заполните все поля!")
            return

        try:
            cur = connection.cursor()
            cur.execute('INSERT INTO "Клиенты" ("Фио", "Телефон", "Пароль") VALUES (%s, %s, %s) RETURNING id',
                        (fio, phone, password))
            cid = cur.fetchone()[0]
            connection.commit()
            cur.close()

            global current_client_id, current_client_fio
            current_client_id = cid
            current_client_fio = fio

            phone_entry.delete(0, 'end')
            phone_entry.insert(0, phone)
            phone_entry.config(state='disabled')

            password_entry.delete(0, 'end')
            password_entry.insert(0, password)
            password_entry.config(state='disabled')

            fio_label.config(text=f"👤 {fio}")
            login_btn.config(text="Выйти", command=logout_client)
            reg_btn.config(state='disabled')

            reg_win.destroy()
            messagebox.showinfo("Успех", "Вы зарегистрированы и вошли!")

        except Exception as e:
            connection.rollback()
            messagebox.showerror("Ошибка", "Такой телефон уже существует или ошибка БД!")

    tk.Button(reg_win, text="Зарегистрироваться", command=save_reg,
              bg="#FF69B4", fg="white", font=("Segoe UI", 11, "bold"), relief="flat",
              padx=20, pady=8).pack(pady=15)


def logout_client():
    global current_client_id, current_client_fio
    current_client_id = None
    current_client_fio = None

    fio_label.config(text="ФИО: не авторизован")
    phone_entry.config(state='normal')
    password_entry.config(state='normal')
    phone_entry.delete(0, 'end')
    password_entry.delete(0, 'end')
    login_btn.config(text="Войти", command=login_client)
    reg_btn.config(state='normal')


# ==========================================
# КЛИЕНТСКОЕ ОКНО
# ==========================================
def open_client_window():
    global phone_entry, password_entry, login_btn, reg_btn, fio_label
    global catalog_tree, cart_tree, orders_tree, total_label

    root.withdraw()
    new = tk.Toplevel(root)
    new.title("Flowers House - Клиент")
    new.geometry("650x600")
    new.protocol("WM_DELETE_WINDOW", lambda: back_to_menu(new))

    client_bg_label = tk.Label(new)
    client_bg_label.place(x=0, y=0, relwidth=1, relheight=1)

    def update_client_bg(event=None):
        w, h = new.winfo_width(), new.winfo_height()
        img = ImageTk.PhotoImage(original_image.resize((w, h), Image.LANCZOS))
        client_bg_label.config(image=img)
        client_bg_label.image = img

    new.bind("<Configure>", update_client_bg)

    tk.Label(new, text="'Fl🌸wers H🌸use'", font=("Lucida Handwriting", 24),
             fg="rosybrown", bg="white").pack(pady=15)

    notebook = ttk.Notebook(new)
    notebook.pack(expand=True, fill="both", padx=10, pady=5)

    # Каталог
    cat_frame = ttk.Frame(notebook)
    notebook.add(cat_frame, text="🌸 Каталог")
    catalog_tree = ttk.Treeview(cat_frame, columns=("Название", "Цвет", "Размер", "Цена", "Остаток"), show='headings')
    for col in ("Название", "Цвет", "Размер", "Цена", "Остаток"):
        catalog_tree.heading(col, text=col)
        catalog_tree.column(col, width=110, anchor='center')
    catalog_tree.pack(fill='both', expand=True, padx=10, pady=10)
    tk.Button(cat_frame, text="➕ В корзину", command=corzina,
              bg="#FF69B4", fg="white", relief="flat").pack(pady=5)
    catalog(catalog_tree)

    # Корзина
    cart_frame = ttk.Frame(notebook)
    notebook.add(cart_frame, text="🛒 Корзина")
    cart_tree = ttk.Treeview(cart_frame, columns=("Название", "Цвет", "Размер", "Цена", "Кол-во"), show='headings')
    for col in ("Название", "Цвет", "Размер", "Цена", "Кол-во"):
        cart_tree.heading(col, text=col)
        cart_tree.column(col, width=110, anchor='center')
    cart_tree.pack(fill='both', expand=True, padx=10, pady=10)
    total_label = tk.Label(cart_frame, text="Итого: 0.00 ₽", font=("Segoe UI", 12, "bold"), fg="#BC8F8F")
    total_label.pack(pady=5)
    tk.Button(cart_frame, text="🗑️ Удалить", command=remove_from_cart,
              bg="#FF69B4", fg="white", relief="flat").pack(pady=3)
    tk.Button(cart_frame, text="💳 Оформить", command=choose_payment,
              bg="#4CAF50", fg="white", relief="flat").pack(pady=5)

    # Мои заказы
    ord_frame = ttk.Frame(notebook)
    notebook.add(ord_frame, text="📦 Мои заказы")
    orders_tree = ttk.Treeview(ord_frame, columns=("ID", "Товар", "Цвет", "Цена", "Время", "Статус", "Оплата"),
                               show='headings')
    for col in ("ID", "Товар", "Цвет", "Цена", "Время", "Статус", "Оплата"):
        orders_tree.heading(col, text=col)
        orders_tree.column(col, width=80, anchor='center')
    orders_tree.pack(fill='both', expand=True, padx=10, pady=10)
    tk.Button(ord_frame, text="🔄 Обновить",
              command=lambda: dannie(orders_tree, current_client_id),
              bg="#FF69B4", fg="white", relief="flat").pack(pady=5)

    # Личный кабинет
    prof_frame = ttk.Frame(notebook)
    notebook.add(prof_frame, text="👤 Кабинет")

    tk.Label(prof_frame, text="Вход в личный кабинет", font=("Segoe UI", 14, "bold"),
             fg="#BC8F8F", bg="#FFF0F5").pack(pady=15)

    tk.Label(prof_frame, text="Телефон:", bg="#FFF0F5", font=("Segoe UI", 10)).pack(pady=3)
    phone_entry = tk.Entry(prof_frame, width=30, font=("Segoe UI", 11))
    phone_entry.pack(pady=3)

    tk.Label(prof_frame, text="Пароль:", bg="#FFF0F5", font=("Segoe UI", 10)).pack(pady=3)
    password_entry = tk.Entry(prof_frame, width=30, show="*", font=("Segoe UI", 11))
    password_entry.pack(pady=3)

    login_btn = tk.Button(prof_frame, text="Войти", command=login_client,
                          bg="#FF69B4", fg="white", font=("Segoe UI", 11, "bold"),
                          relief="flat", padx=30, pady=8)
    login_btn.pack(pady=10)

    reg_btn = tk.Button(prof_frame, text="Регистрация", command=register_client,
                        bg="#BC8F8F", fg="white", font=("Segoe UI", 10, "bold"),
                        relief="flat", padx=20, pady=5)
    reg_btn.pack(pady=5)

    fio_label = tk.Label(prof_frame, text="ФИО: не авторизован", bg="#FFF0F5",
                         fg="#4A3F35", font=("Segoe UI", 11))
    fio_label.pack(pady=10)

    # Стили
    style = ttk.Style()
    style.theme_use('clam')
    style.configure('TNotebook', bg="#FFF0F5", borderwidth=0)
    style.configure('TNotebook.Tab', font=('Times New Roman', 10, 'bold'),
                    background='#F5E6E0', foreground="#4A3F35", padding=[10, 4])
    style.map('TNotebook.Tab', background=[('selected', '#BC8F8F')], foreground=[('selected', 'white')])
    style.configure('Treeview.Heading', relief='flat', background="#BC8F8F", foreground='white',
                    font=('Segoe UI', 10, 'bold'), padding=[8, 4])
    style.configure('Treeview', background="#FFFFFF", foreground="#4A3F35", rowheight=28,
                    font=('Segoe UI', 9), relief='flat', borderwidth=1)


def back_to_menu(new):
    new.destroy()
    root.deiconify()


# КНОПКА
btn = tk.Button(root, text="Перейти в магазин", command=open_client_window,
                fg="#DEB887", font=("Segoe UI", 9, "bold"))


def on_enter(event):
    btn.config(font=("Segoe UI", 11, "bold"), padx=12, pady=12)


def on_leave(event):
    btn.config(font=("Segoe UI", 9, "bold"), padx=10, pady=10)


btn.bind("<Enter>", on_enter)
btn.bind("<Leave>", on_leave)
btn.pack(pady=60)

update_bg()
root.mainloop()