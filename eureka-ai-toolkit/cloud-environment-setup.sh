# Eureka AI Toolkit: cloud environment setup script (paste into the environment's Setup script).
# Runs before Claude starts in each fresh container. Installs the pinned plugins
# from the first checked-out repo that carries eureka-ai-toolkit/. Never fails the session.
for f in */eureka-ai-toolkit/setup.sh; do
  if [ -f "$f" ]; then bash "$f" --quiet || echo "eureka-ai-toolkit: setup reported issues (see above)"; break; fi
done
true
