import glob
from collections import Counter

all_maps = glob.glob("*/3_32/run_all/human_readable_map.txt")

for m in all_maps:
    print(m)
    counter = Counter()
    with open(m) as f:
        lines = f.read().splitlines()
    lines = [l.split(" -> ") for l in lines]
    for src, tgt in lines:
        counter[tgt] += 1
    score = len(counter) / len(lines)
    output_file = m.replace("human_readable_map.txt", "collapse_score.txt")
    with open(output_file, "w") as f:
        f.write(str(score) + "\n")
