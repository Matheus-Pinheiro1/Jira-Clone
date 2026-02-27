module RemindersHelper
  def priority_badge(reminder)
    case reminder.priority
    when 1
      { label: "🟥 Alta",  classes: "border-rose-800 bg-rose-950/30 text-rose-200" }
    when 2
      { label: "🟨 Média", classes: "border-amber-800 bg-amber-950/30 text-amber-200" }
    else
      { label: "🟩 Baixa", classes: "border-emerald-800 bg-emerald-950/30 text-emerald-200" }
    end
  end

  def status_emoji(reminder)
    return "✅" if reminder.completed_at.present?
    return "❌" if reminder.completed_at.nil? && reminder.due_at < Time.current

    "⏳"
  end

  def overdue?(reminder)
    reminder.completed_at.nil? && reminder.due_at < Time.current
  end
end
