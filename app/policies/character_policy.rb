class CharacterPolicy < ApplicationPolicy
  def index?
    @user.present?
  end

  def show?
    @user.present?
  end

  def destroy?
    @user.present? && user.admin?
  end

  def populate?
    @user.present? && user.admin?
  end
end
