###############################
### Step 3: Combine Reads   ### 
### from Multiple Libraries ###
###############################

#Combines collapsed reads from single/multiple libraries for a given sample
rule concat_reads:
    input:
        file = config["files"],
        set = expand("results/adrm/{library}.truncated.gz", library = LIBRARIES.keys()),
    output:
        "results/adrm/{sample}_adrm.fq.gz"
    params:
        sample = lambda wildcards: wildcards.sample
    shell:
        "workflow/scripts/concatenate.sh {input.file} {params.sample}"

