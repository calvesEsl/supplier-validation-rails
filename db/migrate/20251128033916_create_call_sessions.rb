class CreateCallSessions < ActiveRecord::Migration[7.2]
  def change
    create_table :call_sessions do |t|
      t.references :supplier, null: false, foreign_key: true
      t.datetime :started_at
      t.datetime :ended_at
      t.integer :duration
      t.string :result
      t.string :transcript_snippet
      t.string :audio_path

      t.timestamps
    end
  end
end
