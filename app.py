from flask import Flask, render_template, request
from sqlalchemy import create_engine, text

app = Flask(__name__)

# Connexion à la base CarbonFootprint
engine = create_engine("mysql+pymysql://root:Cissou13@127.0.0.1:3306/CarbonFootprint")

# Facteurs d'émission médians du GIEC (en gCO2/kWh)
GIEC_FACTORS = {
    "Coal": 820,
    "Gas": 490,
    "Oil": 740,
    "Hydro": 24,
    "Renewable": 41,
    "Nuclear": 12,
}


def calc_emission(row):
    """Calcule l'émission totale (gCO2/kWh) et le % de contribution de chaque source au CO2."""
    emissions_par_source = {}
    total = 0

    for source, factor in GIEC_FACTORS.items():
        pct = row[source] or 0
        em = (pct / 100) * factor
        emissions_par_source[source] = em
        total += em

    contributions = {}
    for source, em in emissions_par_source.items():
        contributions[source] = round((em / total) * 100, 1) if total > 0 else 0.0

    return round(total, 2), contributions


@app.route("/", methods=["GET", "POST"])
def index():
    with engine.connect() as conn:
        world_rows = [
            dict(r._mapping)
            for r in conn.execute(
                text("SELECT * FROM World ORDER BY (Coal + Gas + Oil) DESC")
            )
        ]
        country_rows = [
            dict(r._mapping)
            for r in conn.execute(text("SELECT * FROM Country ORDER BY Country ASC"))
        ]

    for r in world_rows:
        r["emission"], r["contrib"] = calc_emission(r)
    for r in country_rows:
        r["emission"], r["contrib"] = calc_emission(r)

    selected_country = None
    kwh = 1000
    total_kg_co2 = None

    if request.method == "POST":
        country_name = request.form.get("country")
        kwh = float(request.form.get("kwh") or 1000)
        selected_country = next(
            (c for c in country_rows if c["Country"] == country_name), None
        )
        if selected_country:
            total_kg_co2 = round((selected_country["emission"] * kwh) / 1000, 2)

    return render_template(
        "index.html",
        world_rows=world_rows,
        country_rows=country_rows,
        selected_country=selected_country,
        kwh=kwh,
        total_kg_co2=total_kg_co2,
    )


if __name__ == "__main__":
    app.run(debug=True)
