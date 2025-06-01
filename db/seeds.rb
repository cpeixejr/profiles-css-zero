# db/seeds.rb - Versão Corrigida
# ==============================================================================
# SEEDS PARA POPULAR A APLICAÇÃO COM DADOS DE EXEMPLO
# ==============================================================================

# Limpar dados existentes em desenvolvimento
if Rails.env.development?
  puts "🧹 Limpando dados existentes..."

  # Limpar associações primeiro
  if ActiveRecord::Base.connection.table_exists?('developers_technologies')
    ActiveRecord::Base.connection.execute("DELETE FROM developers_technologies")
  end

  # Depois limpar os models
  Developer.destroy_all if defined?(Developer)
  User.destroy_all if defined?(User) && User.respond_to?(:destroy_all)
  Technology.destroy_all if defined?(Technology)
end

puts "🌱 Criando dados iniciais..."

# ==============================================================================
# 1. TECNOLOGIAS
# ==============================================================================
puts "📚 Criando tecnologias..."

technologies_data = [
  # Backend
  { name: "Ruby on Rails", slug: "rails", description: "Framework web full-stack", color: "#CC0000" },
  { name: "Ruby", slug: "ruby", description: "Linguagem de programação", color: "#CC342D" },
  { name: "Python", slug: "python", description: "Linguagem versátil", color: "#3776AB" },
  { name: "Django", slug: "django", description: "Framework web Python", color: "#092E20" },
  { name: "Node.js", slug: "node", description: "Runtime JavaScript", color: "#339933" },
  { name: "Express.js", slug: "express", description: "Framework Node.js", color: "#000000" },
  { name: "PHP", slug: "php", description: "Linguagem web", color: "#777BB4" },
  { name: "Laravel", slug: "laravel", description: "Framework PHP", color: "#FF2D20" },

  # Frontend
  { name: "JavaScript", slug: "javascript", description: "Linguagem web", color: "#F7DF1E" },
  { name: "TypeScript", slug: "typescript", description: "JavaScript tipado", color: "#3178C6" },
  { name: "React", slug: "react", description: "Biblioteca UI", color: "#61DAFB" },
  { name: "Vue.js", slug: "vue", description: "Framework progressivo", color: "#4FC08D" },
  { name: "Angular", slug: "angular", description: "Framework completo", color: "#DD0031" },
  { name: "Next.js", slug: "nextjs", description: "Framework React", color: "#000000" },
  { name: "Nuxt.js", slug: "nuxtjs", description: "Framework Vue", color: "#00DC82" },
  { name: "Svelte", slug: "svelte", description: "Compilador UI", color: "#FF3E00" },

  # Styling
  { name: "CSS", slug: "css", description: "Estilização web", color: "#1572B6" },
  { name: "Sass", slug: "sass", description: "CSS pré-processado", color: "#CC6699" },
  { name: "Tailwind CSS", slug: "tailwind", description: "Framework CSS utility", color: "#06B6D4" },
  { name: "Bootstrap", slug: "bootstrap", description: "Framework CSS", color: "#7952B3" },

  # Databases
  { name: "PostgreSQL", slug: "postgresql", description: "Banco relacional", color: "#336791" },
  { name: "MySQL", slug: "mysql", description: "Banco relacional", color: "#4479A1" },
  { name: "MongoDB", slug: "mongodb", description: "Banco NoSQL", color: "#47A248" },
  { name: "Redis", slug: "redis", description: "Cache e banco em memória", color: "#DC382D" },
  { name: "SQLite", slug: "sqlite", description: "Banco embarcado", color: "#003B57" },

  # DevOps
  { name: "Docker", slug: "docker", description: "Containerização", color: "#2496ED" },
  { name: "Kubernetes", slug: "kubernetes", description: "Orquestração", color: "#326CE5" },
  { name: "AWS", slug: "aws", description: "Cloud computing", color: "#FF9900" },
  { name: "Google Cloud", slug: "gcp", description: "Plataforma cloud", color: "#4285F4" },
  { name: "Azure", slug: "azure", description: "Cloud Microsoft", color: "#0078D4" },
  { name: "Heroku", slug: "heroku", description: "PaaS deployment", color: "#430098" },

  # Tools
  { name: "Git", slug: "git", description: "Controle de versão", color: "#F05032" },
  { name: "GitHub", slug: "github", description: "Hospedagem Git", color: "#181717" },
  { name: "Figma", slug: "figma", description: "Design de interface", color: "#F24E1E" },
  { name: "GraphQL", slug: "graphql", description: "Query language", color: "#E10098" },
  { name: "REST API", slug: "rest", description: "Arquitetura web", color: "#009639" },
  { name: "Sidekiq", slug: "sidekiq", description: "Background jobs", color: "#B1003E" },
  { name: "Elasticsearch", slug: "elasticsearch", description: "Motor de busca", color: "#005571" }
]

technologies = []
technologies_data.each do |tech_data|
  tech = Technology.find_or_create_by(slug: tech_data[:slug]) do |t|
    t.name = tech_data[:name]
    t.description = tech_data[:description]
    t.color = tech_data[:color]
  end
  technologies << tech
end

puts "✅ #{technologies.count} tecnologias criadas!"

# ==============================================================================
# 2. USUÁRIOS (apenas se usando Devise)
# ==============================================================================
users = []

if defined?(User) && User.respond_to?(:create!)
  puts "👥 Criando usuários..."

  users_data = [
    {
      email: "ana.santos@email.com",
      first_name: "Ana",
      last_name: "Santos",
      title: "Full Stack Developer",
      location: "São Paulo, SP",
      bio: "Desenvolvedora full-stack com 5 anos de experiência em Ruby on Rails e React. Apaixonada por criar soluções elegantes e eficientes."
    },
    {
      email: "rafael.costa@email.com",
      first_name: "Rafael",
      last_name: "Costa",
      title: "Frontend Specialist",
      location: "Rio de Janeiro, RJ",
      bio: "Especialista em React e TypeScript. Focado em criar interfaces modernas e acessíveis que proporcionam excelente experiência do usuário."
    },
    {
      email: "marina.silva@email.com",
      first_name: "Marina",
      last_name: "Silva",
      title: "Backend Engineer",
      location: "Belo Horizonte, MG",
      bio: "Engenheira backend especializada em Python e Django. Experiência em arquitetura de sistemas escaláveis e cloud computing."
    },
    {
      email: "lucas.oliveira@email.com",
      first_name: "Lucas",
      last_name: "Oliveira",
      title: "Full Stack Developer",
      location: "Porto Alegre, RS",
      bio: "Desenvolvedor versátil com experiência em Rails, Vue.js e DevOps. Sempre em busca de aprender novas tecnologias."
    },
    {
      email: "camila.ferreira@email.com",
      first_name: "Camila",
      last_name: "Ferreira",
      title: "Frontend Developer",
      location: "Recife, PE",
      bio: "Desenvolvedora frontend com foco em React e design systems. Experiência em GraphQL e arquitetura de componentes."
    },
    {
      email: "thiago.pereira@email.com",
      first_name: "Thiago",
      last_name: "Pereira",
      title: "Senior Rails Developer",
      location: "Fortaleza, CE",
      bio: "Desenvolvedor Rails sênior com 8 anos de experiência. Especialista em otimização de performance e mentoria técnica."
    }
  ]

  users_data.each do |user_data|
    user = User.find_or_create_by(email: user_data[:email]) do |u|
      u.first_name = user_data[:first_name]
      u.last_name = user_data[:last_name]
      u.title = user_data[:title] if u.respond_to?(:title=)
      u.location = user_data[:location] if u.respond_to?(:location=)
      u.bio = user_data[:bio] if u.respond_to?(:bio=)
      u.password = "password123"
      u.password_confirmation = "password123"
      u.confirmed_at = Time.current if u.respond_to?(:confirmed_at=)
      u.terms_accepted = true if u.respond_to?(:terms_accepted=)
    end
    users << user
  end

  puts "✅ #{users.count} usuários criados!"
else
  puts "⚠️  Model User não encontrado, pulando criação de usuários..."
end

# ==============================================================================
# 3. DEVELOPERS
# ==============================================================================
puts "👨‍💻 Criando perfis de desenvolvedores..."

developers_data = [
  {
    name: "Ana Julia Santos",
    title: "Full Stack Developer",
    location: "São Paulo, SP",
    bio: "Desenvolvedora full-stack com 5 anos de experiência em Ruby on Rails e React. Apaixonada por criar soluções elegantes e eficientes.",
    available: true,
    featured: true,
    hourly_rate: 85.0,
    experience_years: 5,
    github_url: "https://github.com/anasantos",
    linkedin_url: "https://linkedin.com/in/anasantos",
    portfolio_url: "https://anasantos.dev",
    tech_slugs: %w[rails ruby javascript react postgresql docker]
  },
  {
    name: "Rafael Costa",
    title: "Frontend Specialist",
    location: "Rio de Janeiro, RJ",
    bio: "Especialista em React e TypeScript. Focado em criar interfaces modernas e acessíveis que proporcionam excelente experiência do usuário.",
    available: true,
    featured: true,
    hourly_rate: 75.0,
    experience_years: 4,
    github_url: "https://github.com/rafaelcosta",
    linkedin_url: "https://linkedin.com/in/rafaelcosta",
    tech_slugs: %w[react javascript typescript nextjs tailwind figma]
  },
  {
    name: "Marina Silva",
    title: "Backend Engineer",
    location: "Belo Horizonte, MG",
    bio: "Engenheira backend especializada em Python e Django. Experiência em arquitetura de sistemas escaláveis e cloud computing.",
    available: false,
    featured: true,
    hourly_rate: 90.0,
    experience_years: 6,
    github_url: "https://github.com/marinasilva",
    linkedin_url: "https://linkedin.com/in/marinasilva",
    tech_slugs: %w[python django postgresql aws docker kubernetes]
  },
  {
    name: "Lucas Oliveira",
    title: "Full Stack Developer",
    location: "Porto Alegre, RS",
    bio: "Desenvolvedor versátil com experiência em Rails, Vue.js e DevOps. Sempre em busca de aprender novas tecnologias.",
    available: true,
    featured: true,
    hourly_rate: 70.0,
    experience_years: 3,
    github_url: "https://github.com/lucasoliveira",
    linkedin_url: "https://linkedin.com/in/lucasoliveira",
    tech_slugs: %w[rails vue javascript mysql sidekiq redis]
  },
  {
    name: "Camila Ferreira",
    title: "Frontend Developer",
    location: "Recife, PE",
    bio: "Desenvolvedora frontend com foco em React e design systems. Experiência em GraphQL e arquitetura de componentes.",
    available: true,
    featured: true,
    hourly_rate: 80.0,
    experience_years: 4,
    github_url: "https://github.com/camilaferreira",
    linkedin_url: "https://linkedin.com/in/camilaferreira",
    tech_slugs: %w[react javascript graphql tailwind typescript figma]
  },
  {
    name: "Thiago Pereira",
    title: "Senior Rails Developer",
    location: "Fortaleza, CE",
    bio: "Desenvolvedor Rails sênior com 8 anos de experiência. Especialista em otimização de performance e mentoria técnica.",
    available: false,
    featured: true,
    hourly_rate: 120.0,
    experience_years: 8,
    github_url: "https://github.com/thiagopereira",
    linkedin_url: "https://linkedin.com/in/thiagopereira",
    tech_slugs: %w[rails ruby postgresql redis elasticsearch sidekiq docker]
  }
]

developers = []
developers_data.each_with_index do |dev_data, index|
  tech_slugs = dev_data.delete(:tech_slugs)

  # Associar user se existir
  if users.any? && users[index]
    dev_data[:user] = users[index]
  end

  developer = Developer.create!(dev_data)

  # Associar tecnologias
  tech_slugs.each do |slug|
    tech = technologies.find { |t| t.slug == slug }
    if tech
      developer.technologies << tech
    end
  end

  developers << developer
end

puts "✅ #{developers.count} desenvolvedores criados!"

# ==============================================================================
# ESTATÍSTICAS FINAIS
# ==============================================================================
puts ""
puts "🎉 Seeds executado com sucesso!"
puts "📊 Estatísticas:"
puts "   - #{Technology.count} tecnologias"
puts "   - #{User.count} usuários" if defined?(User)
puts "   - #{Developer.count} desenvolvedores"
puts ""
puts "🚀 Aplicação pronta para uso!"
puts "   Acesse: http://localhost:3000"
