###########################
### Step 2: Remove      ###
###   Illumina Adapters ###
###########################

#This rule removes adapters from demultiplexed, paired-end fastq reads
rule adapter_removal:
    input: 
    	path = lambda wildcards: PATHS[wildcards.library]
    output:
	    trimmed = "results/adrm/{library}.truncated.gz",
	    discarded = "results/adrm/{library}.discarded.gz",
	    settings = "results/adrm/{library}.settings"
    params:
        library = lambda wildcards: wildcards.library
    conda:
        "../envs/adapter_removal.yaml"
    shell:
        "workflow/scripts/adapter_removal.sh {input.path} {params.library}"
