# frozen_string_literal: true

require_relative '../spec_helper'

RSpec.describe Orthoses::ApmTraceable do
  LOADER = lambda {
    class User
      include ApmTraceable::Tracer

      trace_methods :invite
    end
  }

  subject do
    Orthoses::ApmTraceable.new(
      Orthoses::Store.new(LOADER)
    ).call
  end

  it 'extends User with ApmTraceable::Tracer::ClassMethods' do
    store = subject

    expect(store['User'].to_rbs).to eq <<~RBS
        class User
          extend ApmTraceable::Tracer::ClassMethods
        end
      RBS
  end
end
