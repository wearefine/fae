require 'spec_helper'

feature 'slug' do

  context "when there's only on slugger" do
    scenario 'should slug the slugger', js: true do
      admin_login
      visit new_admin_release_path

      fill_in 'release_name', with: "!St. John's @#!*  What?"
      expect(find_field('Slug').value).to eq('st-johns')
    end
  end

  context "when there's multiple sluggers" do
    scenario 'should slug all sluggers', js: true do
      ## TODO: update Judge version
      # admin_login
      # visit new_admin_release_path

      # fill_in 'Name', with: "So what'cho what'cho"
      # fill_in 'Vintage', with: "What'cho want?!"
      # expect(find_field('Slug').value).to eq('so-whatcho-wha-whatcho-want')
    end
  end

  context "when there's a selector slugger" do
    scenario 'should slug all sluggers', js: true do
      ## TODO: update Judge version
      # varietal = FactoryBot.create(:varietal, name: "Monkey")
      # admin_login
      # visit new_admin_release_path

      # fill_in 'Name', with: "George"
      # page.find('#release_varietal_id_chosen').click
      # page.find('#release_varietal_id_chosen .active-result', text: varietal.name).click
      # expect(find_field('Slug').value).to eq('george-monkey')
    end
  end

  context "when there's a nested slugger" do
    scenario 'should slug the nested form independently of the parent form', js: true do
      release = FactoryBot.create(:release, name: 'Parent Release')

      admin_login
      visit edit_admin_release_path(release)

      click_link 'Add Aroma'
      expect(page).to have_css('#aroma_slug')

      fill_in 'aroma_name', with: 'My Brand New Smell!'
      expect(find('#aroma_slug').value).to eq('my-brand-new-smell')
      expect(find('#release_slug').value).to eq('')

      fill_in 'release_name', with: 'Updated Release'
      expect(find('#release_slug').value).to eq('updated-release')
      expect(find('#aroma_slug').value).to eq('my-brand-new-smell')
    end

    scenario 'should slug the nested form when the parent already has a slug', js: true do
      release = FactoryBot.create(:release, name: 'Parent Release', slug: 'parent-release')

      admin_login
      visit edit_admin_release_path(release)

      click_link 'Add Aroma'
      expect(page).to have_css('#aroma_slug')

      fill_in 'aroma_name', with: 'Lavender Haze'
      expect(find('#aroma_slug').value).to eq('lavender-haze')
      expect(find('#release_slug').value).to eq('parent-release')
    end
  end

  context "when the slug has accented characters" do
    scenario 'should slug the slugger', js: true do
      admin_login
      visit new_admin_release_path

      fill_in 'release_name', with: "Á förêígn dîÂlëçt ìs gôòd fór thè söül"
      # Character count limits, sadly
      expect(find_field('Slug').value).to eq('a-foreign-diale')
    end
  end

end
