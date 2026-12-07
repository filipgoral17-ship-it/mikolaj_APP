%%writefile app.py
import streamlit as st
import matplotlib.pyplot as plt
import matplotlib.patches as patches
import random

# Ustawienia strony Streamlit
st.set_page_config(page_title="Świąteczny Kreator Pokoju", layout="centered")
st.title("🎄 Świąteczny Kreator Pokoju z Mikołajem 🎅")

# --- Panel boczny z kontrolkami (Sidebar) ---
st.sidebar.header("Ustawienia personalizacji")

# 1. Kolor ścian
kolor_scian = st.sidebar.color_picker("Kolor ścian", "#FFEB3B")

# 2. Kolor stroju Mikołaja
kolor_stroju = st.sidebar.color_picker("Kolor stroju Mikołaja", "#D32F2F")

# 3. Wielkość choinki
skala_choinki = st.sidebar.slider("Wielkość choinki (skala)", min_value=0.5, max_value=1.5, value=1.0, step=0.1)

def rysuj_pokoj(ax, kolor_scian, skala_choinki):
    """Funkcja rysująca tło pokoju z kominkiem, choinką oraz oknem, za którym widać nocne niebo i gwiazdy."""
    # 1. Ściany pokoju
    ax.set_facecolor(kolor_scian)

    # Podłoga (drewniane deski - dolna część)
    podloga = patches.Rectangle((-10, -10), 20, 4, color='#5D4037', zorder=1)
    ax.add_patch(podloga)
    # Linie podziału desek podłogowych
    for x in range(-9, 10, 3):
        ax.plot([x, x], [-10, -6], color='#3E2723', linewidth=1.5, zorder=1.5)

    # 2. Okno po lewej stronie
    okno_rama = patches.Rectangle((-8.5, 3.5), 4.5, 4.5, color='#3E2723', zorder=1.5)
    ax.add_patch(okno_rama)
    okno_szyba = patches.Rectangle((-8.2, 3.8), 3.9, 3.9, color='#0B1D3A', zorder=1.6)
    ax.add_patch(okno_szyba)

    # Gwiazdy za oknem (ustawione na stały seed, aby nie migotały przy każdej zmianie widgetu)
    random.seed(42)
    for _ in range(8):
        gx = random.uniform(-8.0, -4.5)
        gy = random.uniform(4.0, 7.5)
        ax.plot(gx, gy, '*', color='#FFD700', markersize=random.uniform(3, 7), zorder=1.7)

    # Szprosy
    ax.plot([-6.25, -6.25], [3.8, 7.7], color='#3E2723', linewidth=3, zorder=1.8)
    ax.plot([-8.2, -4.3], [5.75, 5.75], color='#3E2723', linewidth=3, zorder=1.8)

    # 3. Kominek
    kominek_obudowa = patches.Rectangle((4, -6), 5.5, 6, color='#A1887F', zorder=1.5)
    ax.add_patch(kominek_obudowa)
    kominek_palenisko = patches.Rectangle((5, -6), 3.5, 3.5, color='black', zorder=2)
    ax.add_patch(kominek_palenisko)
    ogien_zew = patches.Polygon([[6.0, -6.0], [7.5, -6.0], [6.75, -4.0]], color='#FF9800', zorder=2.5)
    ogien_wew = patches.Polygon([[6.3, -6.0], [7.2, -6.0], [6.75, -4.5]], color='#FFEB3B', zorder=2.6)
    ax.add_patch(ogien_zew)
    ax.add_patch(ogien_wew)
    drewno = patches.Rectangle((5.8, -5.8), 1.9, 0.4, color='#5D4037', zorder=2.4)
    ax.add_patch(drewno)
    polka = patches.Rectangle((3.7, 0), 6.1, 0.5, color='#3E2723', zorder=2)
    ax.add_patch(polka)

    # 4. Choinka z uwzględnieniem skalowania
    # Punkt bazowy zakotwiczenia choinki (środek pnia na dole podłogi)
    cx, cy = -7.0, -6.0
    
    # Pień choinki
    pien_width = 1.0 * skala_choinki
    pien_height = 1.5 * skala_choinki
    pien = patches.Rectangle((cx - pien_width/2, cy), pien_width, pien_height, color='#4E342E', zorder=1.5)
    ax.add_patch(pien)

    # Przesunięcie pionowe gałęzi nad pień
    pien_top = cy + pien_height

    # Definicja trójkątów gałęzi (współrzędne lokalne skalowane i przesuwane)
    # Dolna warstwa
    dol_coords = [[cx - 2.5 * skala_choinki, pien_top], [cx + 2.5 * skala_choinki, pien_top], [cx, pien_top + 3.0 * skala_choinki]]
    choinka_dol = patches.Polygon(dol_coords, color='#1B5E20', zorder=2)
    
    # Środkowa warstwa
    srodek_y = pien_top + 1.25 * skala_choinki
    srodek_coords = [[cx - 2.0 * skala_choinki, srodek_y], [cx + 2.0 * skala_choinki, srodek_y], [cx, srodek_y + 3.0 * skala_choinki]]
    choinka_srodek = patches.Polygon(srodek_coords, color='#2E7D32', zorder=2.1)
    
    # Górna warstwa
    gora_y = pien_top + 2.5 * skala_choinki
    gora_coords = [[cx - 1.2 * skala_choinki, gora_y], [cx + 1.2 * skala_choinki, gora_y], [cx, gora_y + 2.5 * skala_choinki]]
    choinka_gora = patches.Polygon(gora_coords, color='#388E3C', zorder=2.2)

    ax.add_patch(choinka_dol)
    ax.add_patch(choinka_srodek)
    ax.add_patch(choinka_gora)

    # Gwiazda na czubku choinki
    czubek_y = gora_y + 2.7 * skala_choinki
    ax.plot(cx, czubek_y, '*', color='#FFD700', markersize=18 * skala_choinki, zorder=3)

    # Bombki (ich pozycje relatywne względem skali)
    kolory_bombek = ['#FF1744', '#FFEA00', '#2979FF', '#FF9100']
    relatywne_pozycje = [
        (0.0, 1.5), (1.0, 0.5), (-1.0, 0.3), (-0.5, -1.0),
        (0.5, -1.3), (-1.5, -1.8), (1.5, -2.0), (0.0, -2.3)
    ]
    # Punkt odniesienia dla bombek (mniej więcej środek geometryczny drzewka)
    srodek_drzewka_y = pien_top + 2.5 * skala_choinki
    for i, (rx, ry) in enumerate(relatywne_pozycje):
        bx = cx + rx * skala_choinki
        by = srodek_drzewka_y + ry * skala_choinki
        bombka = patches.Circle((bx, by), 0.25 * skala_choinki, color=kolory_bombek[i % len(kolory_bombek)], zorder=3)
        ax.add_patch(bombka)

def generuj_rysunek(kolor_scian, kolor_stroju, skala_choinki):
    fig, ax = plt.subplots(figsize=(8, 8))
    fig.patch.set_facecolor(kolor_scian)

    ax.set_xlim(-10, 10)
    ax.set_ylim(-10, 10)
    ax.set_aspect('equal')

    # 1. Świąteczne tło pokoju
    rysuj_pokoj(ax, kolor_scian, skala_choinki)

    # 2. Worek z prezentami za Mikołajem
    worek_x, worek_y = -3.5, -2.5
    worek = patches.Circle((worek_x, worek_y), 2.2, color='#8B4513', zorder=2)
    ax.add_patch(worek)
    ax.plot([-4.5, -2.5], [-0.5, -0.8], color='#FFD700', linewidth=4, zorder=3)

    # 3. Nogi (buty i nogawki)
    nogawka_lewa = patches.Rectangle((-1.5, -7.0), 0.8, 2.0, color=kolor_stroju, zorder=2)
    nogawka_prawa = patches.Rectangle((0.7, -7.0), 0.8, 2.0, color=kolor_stroju, zorder=2)
    ax.add_patch(nogawka_lewa)
    ax.add_patch(nogawka_prawa)

    but_lewy = patches.Ellipse((-1.1, -7.2), 1.2, 0.6, color='black', zorder=3)
    but_prawy = patches.Ellipse((1.1, -7.2), 1.2, 0.6, color='black', zorder=3)
    ax.add_patch(but_lewy)
    ax.add_patch(but_prawy)

    # 4. Czerwony strój (korpus)
    brzuch = patches.Ellipse((0, -3), 6, 5, color=kolor_stroju, zorder=2)
    ax.add_patch(brzuch)

    # Pas Mikołaja
    pas = patches.Rectangle((-2.9, -3.3), 5.8, 0.6, color='black', zorder=3)
    ax.add_patch(pas)
    klamra = patches.Rectangle((-0.5, -3.4), 1.0, 0.8, fill=False, edgecolor='#FFD700', linewidth=3, zorder=4)
    ax.add_patch(klamra)

    # 5. Ręce
    reka_lewa = patches.Ellipse((-3.0, -2.5), 1.8, 0.8, angle=30, color=kolor_stroju, zorder=3)
    rekawiczka_lewa = patches.Circle((-3.8, -2.1), 0.5, color='white', zorder=4)
    ax.add_patch(reka_lewa)
    ax.add_patch(rekawiczka_lewa)

    reka_prawa = patches.Ellipse((3.0, -2.0), 1.8, 0.8, angle=-30, color=kolor_stroju, zorder=3)
    rekawiczka_prawa = patches.Circle((3.8, -1.2), 0.5, color='white', zorder=4)
    ax.add_patch(reka_prawa)
    ax.add_patch(rekawiczka_prawa)

    # 6. Twarz
    twarz = patches.Circle((0, 1), 1.8, color='#FFD1A9', zorder=3)
    ax.add_patch(twarz)

    # Oczy
    oko_lewe = patches.Circle((-0.6, 1.3), 0.15, color='black', zorder=4)
    oko_prawe = patches.Circle((0.6, 1.3), 0.15, color='black', zorder=4)
    ax.add_patch(oko_lewe)
    ax.add_patch(oko_prawe)

    # Nos
    nos = patches.Circle((0, 0.9), 0.2, color='#E57373', zorder=5)
    ax.add_patch(nos)

    # 7. Broda
    punkty_brody = [ 
        (0, -1), (-0.7, -0.8), (0.7, -0.8),
        (-1.2, -0.3), (1.2, -0.3), (-0.4, -1.4), (0.4, -1.4)
    ]
    for px, py in punkty_brody:
        czesc_brody = patches.Circle((px, py), 0.9, color='white', zorder=4)
        ax.add_patch(czesc_brody)

    # 8. Czapka
    czapka_x = [-1.8, 1.8, 0]
    czapka_y = [2.2, 2.2, 5.5]
    czapka = patches.Polygon(xy=list(zip(czapka_x, czapka_y)), color=kolor_stroju, zorder=4)
    ax.add_patch(czapka)

    futro_czapki = patches.Rectangle((-1.9, 1.9), 3.8, 0.5, color='white', zorder=5)
    ax.add_patch(futro_czapki)

    pompon = patches.Circle((0, 5.6), 0.4, color='white', zorder=5)
    ax.add_patch(pompon)

    plt.axis('off')
    return fig

# Generowanie i renderowanie obrazu w Streamlit
fig = generuj_rysunek(kolor_scian, kolor_stroju, skala_choinki)
st.pyplot(fig)
