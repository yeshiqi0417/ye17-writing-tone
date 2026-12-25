@echo off
chcp 65001 >nul
cd /d "%~dp0"
git fetch upstream
if errorlevel 1 goto err
git switch main || goto err
git merge --ff-only upstream/main || goto err
git push origin main || goto err
git switch ye17 || goto err
git rebase main || goto conflict
git push --force-with-lease origin ye17 || goto err
echo.
echo Upstream synced. Now on ye17 branch. If you edited files, commit and push as usual.
if "%SKILL_SYNC_NO_PAUSE%"=="1" exit /b 0
pause
exit /b 0
:conflict
echo.
echo Rebase hit a conflict. Resolve the files, then: git add . ^&^& git rebase --continue ^&^& git push --force-with-lease origin ye17
if "%SKILL_SYNC_NO_PAUSE%"=="1" exit /b 1
pause
exit /b 1
:err
echo.
echo Sync failed. Check network / proxy settings and the upstream remote, then rerun.
git switch ye17 >nul 2>nul
if "%SKILL_SYNC_NO_PAUSE%"=="1" exit /b 1
pause
exit /b 1
