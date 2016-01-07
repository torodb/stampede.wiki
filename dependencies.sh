#!/bin/bash
target="-f $1"
if [ -z $1 ]
then
	echo "You must specify pom.xml path for com.torodb:torodb project."
	exit 1
fi
mvn \
	$target \
	org.kuali.maven.plugins:graph-maven-plugin:1.2.3:dependencies \
	-Dgraph.showTitle=false \
	-Dgraph.showLegend=false \
	-Dgraph.verbose=true \
	-Dgraph.file=$(pwd)/dependencies.png \
	-Dgraph.layout=LINKED \
	-Dgraph.includes=com.torodb*
