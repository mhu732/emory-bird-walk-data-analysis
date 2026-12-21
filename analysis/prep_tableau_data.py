import pandas as pd
df = pd.read_csv("data/lullwater_species.csv")

# convert unknown (X) observation counts to NA
df["observation_count"] = (df["observation_count"].replace("X", pd.NA).astype("Int64"))

# CREATE TEMPORAL COLUMNS

# convert observation date to datetime
df["observation_date"] = pd.to_datetime(df["observation_date"])

df["year"] = df["observation_date"].dt.year
df["month"] = df["observation_date"].dt.month

# convert start time to datetime
df["start_time"] = pd.to_datetime(df["start_time"], format="%I:%M %p")

df["hour"] = df["start_time"].dt.hour

# create two-hour time blocks
df["time_block"] = pd.cut(df["hour"], 
                          bins=[8, 10, 12, 14, 16, 18, 20], 
                          labels=["8-10 AM", "10 AM-12 PM", "12-2 PM", "2-4 PM", "4-6 PM", "6-8 PM"],right=False)

# create additional columns for Tableau
df["month_name"] = df["observation_date"].dt.month_name()
df["time_block_order"] = df["time_block"].cat.codes + 1

# create df with one row per checklist
checklists = df.drop_duplicates(subset="checklist_id").copy()

# CREATE BIRDING METRICS

# calculate species richness
species_richness = df.groupby("checklist_id")["common_name"].nunique()

checklists["species_richness"] = checklists["checklist_id"].map(species_richness)

# identify waterbirds
waterbirds = [
    # Waterfowl (Anatidae)
    "Black-bellied Whistling-Duck",
    "Blue-winged Teal",
    "Bufflehead",
    "Canada Goose",
    "Hooded Merganser",
    "Mallard",
    "Northern Shoveler",
    "Redhead",
    "Ring-necked Duck",
    "Wood Duck",

    # Herons and Egrets (Ardeidae)
    "Great Blue Heron",
    "Great Egret",
    "Green Heron",
    "Little Blue Heron",
    "Snowy Egret",

    # Rails and Coots (Rallidae)
    "American Coot",

    # Grebes (Podicipedidae)
    "Pied-billed Grebe",

    # Cranes (Gruidae)
    "Sandhill Crane",

    # Sandpipers (Scolopacidae)
    "Solitary Sandpiper",
    "Spotted Sandpiper"
]

df["waterbird"] = df["common_name"].isin(waterbirds)

# calculate waterbird richness
waterbird_richness = df[df["waterbird"]].groupby("checklist_id")["common_name"].nunique()

checklists["waterbird_richness"] = checklists["checklist_id"].map(waterbird_richness).fillna(0).astype(int)

# calculate flock frequency
flock_threshold = 15

flock_observed = ((df["observation_count"] >= flock_threshold).groupby(df["checklist_id"]).any(skipna=False))

checklists["flock_observed"] = checklists["checklist_id"].map(flock_observed)

# convert boolean values to nullable integers for Tableau
checklists["flock_observed"] = (checklists["flock_observed"].astype("Int64"))

# SELECT RELEVANT COLUMNS FOR TABLEAU DATASETS

checklist_summary = checklists[[
        "checklist_id",
        "observation_date",
        "year",
        "month",
        "month_name",
        "time_block",
        "time_block_order",
        "duration_min",
        "effort_distance_km",
        "species_richness",
        "waterbird_richness",
        "flock_observed"
]].copy()

species_observations = df[[
        "checklist_id",
        "common_name",
        "observation_count",
        "waterbird"
]].copy()

# VERIFY DATASETS

# one row per checklist
assert checklist_summary["checklist_id"].is_unique

# one row per species per checklist
assert not species_observations.duplicated(subset=["checklist_id", "common_name"]).any()

# both datasets contain the same checklist IDs
assert set(checklist_summary["checklist_id"]) == set(species_observations["checklist_id"])

# all observations have valid time blocks
assert checklist_summary["time_block"].notna().all()

# print summary statistics to compare against eda numbers
print("Number of checklists:", len(checklist_summary))
print("Number of species observations:", len(species_observations))
print("Unique species:", species_observations["common_name"].nunique())
print("Median species richness:", checklist_summary["species_richness"].median())
print("Median waterbird richness:", checklist_summary["waterbird_richness"].median())
print("Mean waterbird richness:", checklist_summary["waterbird_richness"].mean().round(2))
print("Flock frequency:", (checklist_summary["flock_observed"].mean() * 100).round(2))
print("Unknown flock observations:", checklist_summary["flock_observed"].isna().sum())

# EXPORT DATA
checklist_summary.to_csv("data/tableau/checklist_summary.csv", index=False)

species_observations.to_csv("data/tableau/species_observations.csv", index=False)

print("Tableau datasets exported successfully.")