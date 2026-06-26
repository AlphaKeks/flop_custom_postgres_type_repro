for _ <- 0..100 do
  major = trunc(:rand.uniform() * 10)
  minor = trunc(:rand.uniform() * 10)
  patch = trunc(:rand.uniform() * 10)

  %Repro.Version{version: Version.parse!("#{major}.#{minor}.#{patch}")}
  |> Repro.Repo.insert!(conflict_target: :version, on_conflict: :nothing)
end
