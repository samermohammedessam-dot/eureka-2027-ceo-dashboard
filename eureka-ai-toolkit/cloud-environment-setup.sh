# Eureka AI Toolkit: cloud environment setup script (paste into the environment's Setup script).
# Runs before Claude starts in each fresh container. Installs the pinned plugins from the first
# checkout that carries the toolkit: a project's eureka-ai-toolkit/ folder, or the central
# eureka-ai-toolkit repository itself. Never fails the session.
for f in */eureka-ai-toolkit/setup.sh eureka-ai-toolkit/setup.sh; do
  if [ -f "$f" ]; then bash "$f" --quiet || echo "eureka-ai-toolkit: setup reported issues"; break; fi
done
true
