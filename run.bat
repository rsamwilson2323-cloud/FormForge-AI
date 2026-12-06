@echo off
title Starting Local n8n Server...
echo ===================================================
echo  Starting n8n locally...
echo ===================================================
echo.

:: Open the main n8n Workflows Dashboard in your browser
start "" "http://localhost:5678/home/workflows"

:: Start the n8n server
npx n8n