# ─── Framework-Specific Entrypoint ───────────────────────────────────

say "📦 Creating Inertia entrypoint...", :cyan

entrypoint_ext = (framework == "react") ? component_ext : js_ext
entrypoint_path = "#{js_destination_path}/entrypoints/inertia.#{entrypoint_ext}"

case framework
when "react"
  if use_starter_kit
    file entrypoint_path, <%= code("react/starter-inertia.tsx.tt") %>
  else
    file entrypoint_path, <%= code("react/inertia.jsx.tt") %>
  end
when "vue"
  if use_starter_kit
    file entrypoint_path, <%= code("vue/starter-inertia.ts.tt") %>
  else
    file entrypoint_path, <%= code("vue/inertia.js.tt") %>
  end
when "svelte"
  if use_starter_kit
    file entrypoint_path, <%= code("svelte/starter-inertia.ts.tt") %>
  else
    file entrypoint_path, <%= code("svelte/inertia.js.tt") %>
  end
end

say "  Entrypoint created: #{entrypoint_path} ✓", :green
