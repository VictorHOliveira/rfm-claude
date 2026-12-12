*** Settings ***
Documentation  Hub of the project: every library, variable file and resource is imported here.
...            Every other .robot file imports only this file.

# LIBRARIES
Library  String
Library  BuiltIn
Library  DateTime
Library  Collections
Library  OperatingSystem
Library  Browser  timeout=10s
Library  RequestsLibrary
Library  FakerLibrary  locale=en_US

# CONFIG HELPER (fallback for ROOT when it is not passed with -v ROOT:...)
Variables  ${CURDIR}/config_helper.py

# DATA/VARIABLES
Resource  ${CURDIR}/../Data/Variables/CommonVariables.robot

# RESOURCES/KEYWORDS
Resource  ${CURDIR}/Keywords/kws_highlevel.robot
Resource  ${CURDIR}/Keywords/kws_mediumlevel.robot
Resource  ${CURDIR}/Keywords/kws_lowlevel.robot

# PAGEOBJECTS
Resource  ${CURDIR}/../PageObjects/CommonElements.robot
Resource  ${CURDIR}/../PageObjects/Home.robot
Resource  ${CURDIR}/../PageObjects/RegisterUser.robot
Resource  ${CURDIR}/../PageObjects/Search.robot
