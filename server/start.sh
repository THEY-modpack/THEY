#!/usr/bin/env bash
cd -- "$(dirname -- "$0")"
export TERM=dumb

# !!! Replace with your Java 25 installation path \/
JAVA="/opt/temurin-25-jre/bin/java"

CLEANROOM=$(basename "$(printf '%s\n' libraries/com/cleanroommc/cleanroom/*-alpha | sort -V | tail -n1)")
# !!! Replace Xmx/Xms if needed \/
# !!! Replace the Cleanroom JAR name if needed \|
exec "$JAVA" \
	-Xms6G \
	-Xmx6G \
	@user_jvm_args.txt \
	@libraries/com/cleanroommc/cleanroom/"$CLEANROOM"/unix_args.txt \
	nogui "$@"