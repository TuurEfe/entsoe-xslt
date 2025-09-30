# Entsoe xslt conversions
Xsl transformations for entsoe data.

This is not a complete solution, but simple conversions for entsoe data to improve the readability and usability for some use cases.

- entsoedatenormalizer.xslt - Change date information into easier to read dataset.
Adds the start and end timestamps to each data point, changes the time information into xml standard timestamps, entsoe data uses shorter format that is not directly compatible with xml date.

# Requirements for converting data
Minimum:
- xslt 1.0 transformer, for example xsltproc
- entsoe data to convert

# Requirements for using the example scripts:
- bash shell
- curl and entsoe token to fetch the entsoe data
- yq command to convert the xml to json
- date command for file name generation for script output to file

# How to use
1. obtain entsoe data
2. run entsoedatenormalizer.xslt to normalize the data

# xsltproc example
xsltproc entsoedatenormalizer.xslt entsoedata.xslt > converted.xslt

# bash example scripts
- entsoe.sh For getting entsoe data for Finland market for today and tomorrow to stdout. The script reads the entsoe token from token.txt file. (Obtain your personal entsoe token from entsoe website)
- entsoetofile.sh For getting the entsoe data for Finland market to a file
- normalize.sh For running the normalizer xslt using xsltproc for xtdin
- convert.sh for converting the entsoe file into json with timestamps. Needs file name as parameter.

# How to use the examples
Preparation: grant user execute permission for the .sh files
'''
chmod u+x *.sh
'''

Get entsoe data for Finland market from today and tomorrow into an xml file.
'''bash
./entsoetofile.sh
'''

Display the latest xml file in current directory as json with timestamps
'''bash
./convert.sh `ls -1t *.xml | head -1`
'''

Get the data and pipe it directly to conversion without saving it as file
'''bash
./entsoe.sh | ./normalize.sh | ./tojson.sh
'''

