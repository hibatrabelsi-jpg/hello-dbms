"""Carbon footprint calculator: Flask app on top of the CarbonFootprint MySQL database."""
import math

from flask import Flask, render_template, request
from sqlalchemy import create_engine, text

app = Flask(__name__)
engine = create_engine("mysql+pymysql://root@localhost/CarbonFootprint")

# Median CO2 emissions of each source in gCO2/kWh (IPCC 2014)
MEDIAN_CO2 = {
    "coal": 820,
    "gas": 490,
    "oil": 740,
    "hydro": 24,
    "renewable": 41,
    "nuclear": 12,
}
SOURCE_NAMES = {
    "coal": "Coal",
    "gas": "Natural gas",
    "oil": "Oil",
    "hydro": "Hydro",
    "renewable": "Renewable (solar)",
    "nuclear": "Nuclear",
}
HOURS_PER_YEAR = 24 * 365
CO2_PER_TREE_KG = 25  # one tree absorbs about 25 kg of CO2 per year


def get_places():
    """Return the list of countries and the list of world regions."""
    with engine.connect() as conn:
        countries = conn.execute(text("SELECT name FROM country ORDER BY name")).scalars().all()
        regions = conn.execute(text("SELECT region FROM world ORDER BY region")).scalars().all()
    return countries, regions


def get_energy_mix(place):
    """Return the energy mix (%) of a country, or of a region if it is not a country."""
    with engine.connect() as conn:
        mix = conn.execute(
            text("SELECT coal, gas, oil, hydro, renewable, nuclear FROM country WHERE name = :place"),
            {"place": place},
        ).mappings().first()
        if mix is None:
            mix = conn.execute(
                text("SELECT coal, gas, oil, hydro, renewable, nuclear FROM world WHERE region = :place"),
                {"place": place},
            ).mappings().first()
    return mix


def get_preview():
    """Return the first 10 rows of the country table."""
    with engine.connect() as conn:
        return conn.execute(text("SELECT * FROM country ORDER BY name LIMIT 10")).mappings().all()


@app.route("/")
def index():
    countries, regions = get_places()

    # Values chosen by the user in the form (default: Albania, 1 kW)
    place = request.args.get("place", "Albania")
    power_kw = request.args.get("power_kw", 1, type=float)

    mix = get_energy_mix(place)

    # Table: share of each source, median emission and contribution
    rows = []
    total_g_per_kwh = 0
    for source, median in MEDIAN_CO2.items():
        share = mix[source]
        contribution = share * median / 100
        total_g_per_kwh += contribution
        rows.append({
            "name": SOURCE_NAMES[source],
            "share": share,
            "median": median,
            "contribution": round(contribution, 2),
        })

    # Annual emissions (kg) = total (kgCO2/kWh) x hours in a year x power (kW)
    annual_kg = total_g_per_kwh / 1000 * HOURS_PER_YEAR * power_kw
    trees = math.ceil(annual_kg / CO2_PER_TREE_KG)

    return render_template(
        "index.html",
        countries=countries,
        regions=regions,
        place=place,
        power_kw=power_kw,
        rows=rows,
        total=round(total_g_per_kwh, 2),
        annual_kg=round(annual_kg, 2),
        trees=trees,
        preview=get_preview(),
    )


if __name__ == "__main__":
    app.run(debug=True)