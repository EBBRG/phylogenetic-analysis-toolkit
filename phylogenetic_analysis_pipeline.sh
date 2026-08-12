#!/bin/bash

# Get the input filename from the user
input_file="$1"

# Adjust filenames based on the input filename
formatted_file="${input_file%.fa}_format.fa"
aligned_candidates="${input_file%.fa}_1_candidates_sequences.fa.aln"
aligned_references="${input_file%.fa}_1_reference_sequences.fa.aln"
trimmed_candidates="${input_file%.fa}_1_candidates.fa.aln.trim50"
trimmed_references="${input_file%.fa}_1_reference_sequences.fa.aln.trim50"
final_refcandidates="${input_file%.fa}_final_refcandidate_and_probes.fa.aln"

# Step 0: Process sequences and format them
sed 's/|\*|/_/g' "$input_file" | sed 's/ .*//g' > "$formatted_file"

# Step 1: Concatenate reference and candidate sequences
cat ~/tools/core_R_probes_new_unique.fa "$formatted_file" > "${input_file%.fa}_RefAndcandidates.fa"

# Step 2: Align candidate sequences
muscle -super5 "$formatted_file" -output "$aligned_candidates"  -threads 56

# Step 3: Align reference sequences
muscle -super5 ~/tools/core_R_probes_new_unique.fa -output "$aligned_references"  -threads 56

# Step 4: Trim candidate sequences
trimal -in "$aligned_candidates" -out "$trimmed_candidates" -htmlout "${input_file%.fa}_output1.html" -resoverlap 0.70 -seqoverlap 50
# 0.75
# Remove sequences with length less than or equal to three characters
awk '/^>/ {
        if (seq_length > 3) {
            print header
            print sequence
        }
        header = $0
        sequence = ""
        seq_length = 0
        next
    }
    {
        if (!/^>/) {
            gsub("-", "", $0)
            sequence = sequence $0
            seq_length += length($0)
        }
    }
    END {
        if (seq_length > 3) {
            print header
            print sequence
        }
    }' "$trimmed_candidates" > "${input_file%.fa}_trimmed_candidates.fa"

# Step 5: Trim reference sequences
trimal -in "$aligned_references" -out "$trimmed_references" -htmlout "${input_file%.fa}_output1.1.html" -resoverlap 0.70 -seqoverlap 50
# 0.70
# Remove sequences with length less than or equal to three characters
awk '/^>/ {
        if (seq_length > 3) {
            print header
            print sequence
        }
        header = $0
        sequence = ""
        seq_length = 0
        next
    }
    {
        if (!/^>/) {
            gsub("-", "", $0)
            sequence = sequence $0
            seq_length += length($0)
        }
    }
    END {
        if (seq_length > 3) {
            print header
            print sequence
        }
    }' "$trimmed_references" > "${input_file%.fa}_trimmed_references.fa"

# Working with candidate
muscle -super5 "${input_file%.fa}_trimmed_candidates.fa" -output "${input_file%.fa}_2_candidates.fa.aln.trim50.aln"  -threads 56
trimal -in "${input_file%.fa}_2_candidates.fa.aln.trim50.aln" -out "${input_file%.fa}_2_candidates.fa.aln.trim50.aln.trim" -htmlout "${input_file%.fa}_output2.html" -gt 0.5

# Remove sequences with length less than or equal to three characters
awk '/^>/ {
        if (seq_length > 3) {
            print header
            print sequence
        }
        header = $0
        sequence = ""
        seq_length = 0
        next
    }
    {
        if (!/^>/) {
            gsub("-", "", $0)
            sequence = sequence $0
            seq_length += length($0)
        }
    }
    END {
        if (seq_length > 3) {
            print header
            print sequence
        }
    }' "${input_file%.fa}_2_candidates.fa.aln.trim50.aln.trim" > "${input_file%.fa}_filtered_2_candidates.fa"

muscle -super5 "${input_file%.fa}_filtered_2_candidates.fa" -output "${input_file%.fa}_3_candidates.fa.aln.trim50.aln.trim.aln" -threads 56
trimal -in "${input_file%.fa}_3_candidates.fa.aln.trim50.aln.trim.aln" -out "${input_file%.fa}_3_candidate_and_probes.fa" -htmlout "${input_file%.fa}_output3.html" -resoverlap 0.50 -seqoverlap 45
#0.75
# Remove sequences with length less than or equal to three characters
awk '/^>/ {
        if (seq_length > 3) {
            print header
            print sequence
        }
        header = $0
        sequence = ""
        seq_length = 0
        next
    }
    {
        if (!/^>/) {
            gsub("-", "", $0)
            sequence = sequence $0
            seq_length += length($0)
        }
    }
    END {
        if (seq_length > 3) {
            print header
            print sequence
        }
    }' "${input_file%.fa}_3_candidate_and_probes.fa" > "${input_file%.fa}_filtered_3_candidate_and_probes.fa"

muscle -super5 "${input_file%.fa}_filtered_3_candidate_and_probes.fa" -output "${input_file%.fa}_4_candidate_and_probes.fa.aln"  -threads 56
trimal -in "${input_file%.fa}_4_candidate_and_probes.fa.aln" -out "${input_file%.fa}_4_candidate_and_probes.fa.aln.trim" -htmlout "${input_file%.fa}_output4.html" -resoverlap 0.50 -seqoverlap 50
# 0.75,50
# Remove sequences with length less than or equal to three characters
awk '/^>/ {
        if (seq_length > 3) {
            print header
            print sequence
        }
        header = $0
        sequence = ""
        seq_length = 0
        next
    }
    {
        if (!/^>/) {
            gsub("-", "", $0)
            sequence = sequence $0
            seq_length += length($0)
        }
    }
    END {
        if (seq_length > 3) {
            print header
            print sequence
        }
    }' "${input_file%.fa}_4_candidate_and_probes.fa.aln.trim" > "${input_file%.fa}_filtered_4_candidate_and_probes.fa"

muscle -super5 "${input_file%.fa}_filtered_4_candidate_and_probes.fa" -output "${input_file%.fa}_5_candidate_and_probes.fa.aln.trim.aln"  -threads 56
trimal -in "${input_file%.fa}_5_candidate_and_probes.fa.aln.trim.aln" -out "${input_file%.fa}_5_candidate_and_probes.fa.aln.trim.aln.trim" -htmlout "${input_file%.fa}_output5.html"  -resoverlap 0.55 -seqoverlap 55
# 0.75
# Remove sequences with length less than or equal to three characters
awk '/^>/ {
        if (seq_length > 3) {
            print header
            print sequence
        }
        header = $0
        sequence = ""
        seq_length = 0
        next
    }
    {
        if (!/^>/) {
            gsub("-", "", $0)
            sequence = sequence $0
            seq_length += length($0)
        }
    }
    END {
        if (seq_length > 3) {
            print header
            print sequence
        }
    }' "${input_file%.fa}_5_candidate_and_probes.fa.aln.trim.aln" > "${input_file%.fa}_filtered_5_candidate_and_probes.fa"

muscle -super5 "${input_file%.fa}_filtered_5_candidate_and_probes.fa" -output "${input_file%.fa}_6_candidate_and_probes.fa.aln.trim.aln.trim.aln"  -threads 56
trimal -in "${input_file%.fa}_6_candidate_and_probes.fa.aln.trim.aln.trim.aln" -out "${input_file%.fa}_6_candidate_and_probes.fa.aln.trim.aln.trim.aln.trim" -htmlout "${input_file%.fa}_output6.html"  -resoverlap 0.55 -seqoverlap 60
# 0.85,60
# Remove sequences with length less than or equal to three characters
awk '/^>/ {
        if (seq_length > 3) {
            print header
            print sequence
        }
        header = $0
        sequence = ""
        seq_length = 0
        next
    }
    {
        if (!/^>/) {
            gsub("-", "", $0)
            sequence = sequence $0
            seq_length += length($0)
        }
    }
    END {
        if (seq_length > 3) {
            print header
            print sequence
        }
    }' "${input_file%.fa}_6_candidate_and_probes.fa.aln.trim.aln.trim.aln" > "${input_file%.fa}_filtered_6_candidate_and_probes.fa"

muscle -super5 "${input_file%.fa}_filtered_6_candidate_and_probes.fa" -output "${input_file%.fa}_7_candidate_and_probes.fa.aln.trim.aln.trim.aln.trim.aln"  -threads 56
trimal -in "${input_file%.fa}_7_candidate_and_probes.fa.aln.trim.aln.trim.aln.trim.aln" -out "${input_file%.fa}_7_candidate_and_probes.fa.aln.trim.aln.trim.aln.trim.aln.trim" -htmlout "${input_file%.fa}_output7.html"  -resoverlap 0.55 -seqoverlap 65
# 0.75
muscle -super5 "${input_file%.fa}_7_candidate_and_probes.fa.aln.trim.aln.trim.aln.trim.aln.trim" -output "${input_file%.fa}_8_candidate_and_probes.fa.aln.trim.aln.trim.aln.trim.aln.trim.aln"  -threads 56

# Step 6: Concatenate
cat "${input_file%.fa}_trimmed_references.fa" "${input_file%.fa}_8_candidate_and_probes.fa.aln.trim.aln.trim.aln.trim.aln.trim.aln" > "${input_file%.fa}_RefAndcandidates.fa"
muscle -super5 "${input_file%.fa}_RefAndcandidates.fa" -output "${input_file%.fa}_bp_RefAndcandidates.fa.aln"
# modify
awk '/^>/ {gsub(/ .*/, "", $0); print} !/^>/ {print}' "${input_file%.fa}_bp_RefAndcandidates.fa.aln" > "${input_file%.fa}_RefAndcandidates.fa.aln"

ln -s "${input_file%.fa}_RefAndcandidates.fa.aln" "$final_refcandidates"

num_seqs=$(grep -c "^>" "$final_refcandidates")
half_num_seqs=$((num_seqs / 2 + 1))

# Run Gblocks with adjusted parameters
Gblocks "${input_file%.fa}_RefAndcandidates.fa.aln" -t=p -b1="$half_num_seqs" -b2="$half_num_seqs" -b3=8 -b4=5 -b5=a

# Modify the Gblocks output file
sed 's/ //g' "${input_file%.fa}_RefAndcandidates.fa.aln-gb" > "${input_file%.fa}_final_last_MSA.fa"

# iqtree2
iqtree2 -s "${input_file%.fa}_final_last_MSA.fa"  -nt AUTO
